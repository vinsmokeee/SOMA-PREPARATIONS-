// A tiny stand-in for Supabase, for timing page changes in a signed-in shell on this machine only. Made-up user and data; never talks to the live site.
// Usage: node fake-supabase.mjs   (port 54399; writes the test cookie to $NAV_DIR/cookie.json)
import http from "node:http";
import { writeFileSync } from "node:fs";
import { generateKeyPairSync, sign } from "node:crypto";
const PORT = 54399, DIR = process.env.NAV_DIR ?? "/tmp";
const { privateKey, publicKey } = generateKeyPairSync("ec", { namedCurve: "P-256" });
const jwk = { ...publicKey.export({ format: "jwk" }), alg: "ES256", kid: "k1", use: "sig", key_ops: ["verify"] };
const b = (o) => Buffer.from(typeof o === "string" ? o : JSON.stringify(o)).toString("base64url");
const uid = "11111111-1111-4111-8111-111111111111", now = Math.floor(Date.now() / 1000), exp = now + 86400;
const claims = { sub: uid, email: "test@example.com", role: "authenticated", aud: "authenticated", iss: `http://localhost:${PORT}/auth/v1`, aal: "aal2", amr: [{ method: "password", timestamp: now }], session_id: "22222222-2222-4222-8222-222222222222", iat: now, exp };
const head = `${b({ alg: "ES256", typ: "JWT", kid: "k1" })}.${b(claims)}`;
const token = `${head}.${sign("sha256", Buffer.from(head), { key: privateKey, dsaEncoding: "ieee-p1363" }).toString("base64url")}`;
const session = { access_token: token, refresh_token: "r", token_type: "bearer", expires_in: 86400, expires_at: exp, user: { id: uid, email: "test@example.com", aud: "authenticated", app_metadata: {}, user_metadata: {} } };
writeFileSync(`${DIR}/cookie.json`, JSON.stringify({ name: "sb-localhost-auth-token", value: `base64-${b(session)}` }));
const DELAY = Number(process.env.DB_MS ?? 30);
const SLOW = { admin_editor_progress: Number(process.env.SLOW_MS ?? 2600), admin_overview_counts: 450, me_subject_units: 600, my_me_progress: Number(process.env.STUDENT_MS ?? 350), my_training: Number(process.env.STUDENT_MS ?? 380) };
const rpc = {
  my_permissions: ["admin.access", "users.manage", "questions.create", "questions.review", "questions.publish", "reports.view", "ai.run", "payments.verify", "packages.manage", "ca.manage", "support.manage", "audit.read", "exam_config.manage", "syllabus.manage", "evaluations.assign"],
  save_answer: { saved_at: new Date().toISOString() }, my_desks: ["pe"], touch_session: { status: "ok" }, my_two_step_on: false,
  admin_overview_counts: { students: 12, staff: 1, questions_published: 39000, questions_in_review: 5000, source_documents: 10, messages_new: 0, orders_awaiting: 0 },
  admin_online_now: { online_15m: 1, today: 2, week: 3 }, admin_subscriber_counts: { pe: 1, me: 1 }, admin_ai_funds: null,
  admin_editor_progress: { desks: [{ desk: "pe", name: "PE", review: 1, flagged: 2, needs_answers: 0, verified: 0, published: 5, total: 6 }], editors: [], no_desk_waiting: 0 },
};
const tables = {
  profiles: [{ full_name: "Test Student", is_active: true, pathway: "PE", pe_exam_date: "2027-06-01", me_exam_date: null }],
  user_roles: [{ role: "super_admin" }, { role: "student" }],
  notifications: [{ id: "33333333-3333-4333-8333-333333333333", title: "Test note", body: null, link: null, read_at: null, created_at: "2026-12-20T00:00:00Z" }],
  exam_cycles: [{ name: "BCSE 2027", pe_date: null, me_start_date: null, me_end_date: null }],
};
// STUDENT=1: a plain student, to check that staff areas stay closed.
if (process.env.STUDENT) { rpc.my_permissions = []; rpc.my_desks = []; tables.user_roles = [{ role: "student" }]; }
// One tiny exam that can be started, submitted and opened as a result.
const EX = "44444444-4444-4444-8444-444444444444", t0 = new Date().toISOString(); let submitted = false;
const opt = (r) => ["A", "B", "C", "D"].map((label, i) => ({ id: `10000000-0000-4000-8000-00000000000${i}`, label, body: `Option ${label}`, ...(r ? { is_correct: i === 0 } : {}) }));
const att = () => ({ id: EX, status: submitted ? "submitted" : "in_progress", started_at: t0, submitted_at: t0, deadline_at: new Date(Date.parse(t0) + 36e5).toISOString(), server_now: new Date().toISOString(), time_spent_seconds: 5, score: 0, max_score: 1, correct_count: 0, incorrect_count: 0, unanswered_count: 1 });
const exam = { id: "e1", slug: "x", title: "Tiny test", stage: "PE", kind: "mock", instructions: null, duration_minutes: 60, omr_mode: false, negative_mark_per_wrong: 0 };
const ques = (r) => [{ exam_question_id: "00000000-0000-4000-8000-000000000001", number: 1, section: "English", marks: 1, type: "mcq", stem: "Tiny question?", word_limit: null, options: opt(r), selected_option_id: null, is_correct: null, explanation: null, references: [] }];
Object.defineProperties(rpc, {
  create_mock_test: { get: () => { submitted = false; return EX; } }, submit_attempt: { get: () => { submitted = true; return null; } },
  get_attempt_paper: { get: () => ({ attempt: att(), exam, questions: ques(false), answers: [] }) },
  get_attempt_result: { get: () => ({ attempt: att(), exam, questions: ques(true) }) },
});
const log = [];
http.createServer((q, r) => {
  const u = new URL(q.url, "http://x"); let body = "";
  q.on("data", (c) => (body += c)); q.on("end", () => {
    if (u.pathname === "/log") { r.end(JSON.stringify(log.splice(0))); return; }
    const m = u.pathname.match(/^\/rest\/v1\/(rpc\/)?(\w+)/); let out = {}, ms = 5;
    if (u.pathname.endsWith("jwks.json")) out = { keys: [jwk] };
    else if (u.pathname.startsWith("/auth/v1/user")) out = session.user;
    else if (m) { log.push(m[2]); ms = SLOW[m[2]] ?? DELAY; out = m[1] ? (m[2] in rpc ? rpc[m[2]] : null) : (tables[m[2]] ?? []); }
    if (m && !m[1] && (q.headers.accept ?? "").includes("pgrst.object")) out = out[0] ?? null;
    setTimeout(() => {
      r.writeHead(200, { "content-type": "application/json", "content-range": "0-0/0" }); r.end(q.method === "HEAD" ? undefined : JSON.stringify(out));
    }, ms);
  });
}).listen(PORT, () => console.log("fake supabase on", PORT));
