import { lowMarkings, type Allowance } from "@/lib/student/ai-topup";
import "server-only";
import type { AreaData, MePaper, PackageInfo } from "@/components/student/exam-flow";
import type { MeProgressPaper } from "@/components/student/paper-home";
import { accuracy } from "@/lib/analytics";
import { loadLearningData } from "@/lib/analytics-server";
import { createClient } from "@/lib/supabase/server";
import { priceView } from "@/lib/commerce/launch-offer";
import type { TrainingData } from "@/lib/training/model";
import type { ExamState, Stage } from "./exam-state";

const PACKAGE_SLUG: Record<Stage, string> = { PE: "pe-premium", ME: "me-premium" };

/** The Premium package for an exam, as shown on the Free / Premium choice. */
export async function loadPackage(stage: Stage): Promise<PackageInfo> {
  const db = await createClient();
  const [{ data }, { data: offerRows }] = await Promise.all([
    db.from("packages").select("slug, name, price, promo_price, promo_seats, promo_starts_at, promo_ends_at, access_days, features, status").eq("slug", PACKAGE_SLUG[stage]).maybeSingle(),
    db.rpc("packages_launch_offers"),
  ]);
  if (!data || !["available", "coming_soon"].includes(data.status)) return null;
  const row = ((offerRows ?? []) as { slug: string; promo_price: number | null; promo_seats: number | null; seats_left: number | null }[]).find((o) => o.slug === data.slug);
  const offer = row && row.promo_price !== null && row.promo_seats !== null ? { promoPrice: Number(row.promo_price), seats: row.promo_seats, left: row.seats_left ?? 0 } : undefined;
  const view = priceView({ ...data, price: Number(data.price), promo_price: data.promo_price === null ? null : Number(data.promo_price) }, offer, new Date());
  return {
    slug: data.slug, name: data.name, price: view.price, view, accessDays: data.access_days,
    features: Array.isArray(data.features) ? (data.features as string[]) : [], available: data.status === "available",
  };
}

/** The ME papers of a student's category, in order (Paper I, II, III). */
export async function loadMePapers(categoryId: string | null): Promise<MePaper[]> {
  if (!categoryId) return [];
  const db = await createClient();
  const { data } = await db.from("exam_papers").select("id, title, paper_number, exam_paper_categories!inner(category_id)")
    .eq("stage", "ME").eq("exam_paper_categories.category_id", categoryId).order("paper_number");
  return (data ?? []).map((p) => ({ id: p.id, number: p.paper_number, title: p.title }));
}

/** The caller's ME papers with their progress (`my_me_progress`), in order. */
export async function loadMeProgress(paperId?: string): Promise<MeProgressPaper[]> {
  const db = await createClient();
  // One paper's page asks for that paper only (the database then skips the other two).
  const { data } = await db.rpc("my_me_progress", paperId ? { _paper: paperId } : {});
  return Array.isArray(data) ? (data as unknown as MeProgressPaper[]) : [];
}

/** Everything the inside of an exam needs. */
export async function loadArea(stage: Stage, state: ExamState): Promise<AreaData> {
  const db = await createClient();
  const premium = state.premium[stage];
  // Not waited for: the page opens at once and these two parts arrive by themselves.
  const training = Promise.resolve(db.rpc("my_training")).then(({ data }) => {
    const t = (data ?? null) as TrainingData | null;
    return t && t.plan.stage === stage ? t : null;
  }).catch(() => null);
  const progress = stage === "ME" ? loadMeProgress().catch(() => [] as MeProgressPaper[]) : undefined;
  const [learning, allowance, papers, paused] = await Promise.all([
    // The practice menu is only needed to see whether a free PE student has used every free question.
    loadLearningData(stage === "PE" && !premium ? ["PE"] : []),
    stage === "ME" ? db.rpc("my_evaluation_allowance") : Promise.resolve({ data: null }),
    stage === "ME" ? loadMePapers(state.entry.categoryId) : Promise.resolve([] as MePaper[]),
    db.rpc("my_paused_exams"),
  ]);
  const perf = learning.performance;
  const subjects = perf?.by_subject.filter((s) => s.stage === stage) ?? [];
  const answered = subjects.reduce((n, s) => n + s.answered, 0);
  const correct = subjects.reduce((n, s) => n + s.correct, 0);
  const pool = learning.options[stage]?.total ?? 0;
  const freeUsedUp = !premium && (stage === "PE"
    ? pool > 0 && answered >= pool
    : ((allowance.data as { remaining?: number } | null)?.remaining ?? 1) === 0);
  return {
    stage,
    entryLabel: stage === "ME" ? state.entry.label : null,
    premium,
    openAttempt: state.openAttempt[stage],
    paused: ((paused.data ?? []) as { paused: boolean; stage: string }[]).filter((x) => x.paused).length,
    training,
    answered,
    accuracy: answered ? accuracy(correct, answered) : null,
    written: perf?.totals.written_answers ?? 0,
    freeUsedUp,
    aiMarks: stage === "ME" && allowance.data ? { used: (allowance.data as { used: number }).used, limit: (allowance.data as { limit: number }).limit } : null,
    lowMarkings: lowMarkings(allowance.data as Allowance | null),
    premiumSlug: PACKAGE_SLUG[stage],
    papers,
    progress,
  };
}
