import "server-only";
import { createAdminClient } from "@/lib/supabase/admin";
import { getProvider } from "./registry";

/**
 * Server-side payment processing shared by webhooks, the return page and
 * reconciliation. Every path ends in verifyPayment() at the provider followed
 * by the idempotent database functions confirm_payment() / fail_payment().
 */

export type Outcome = { status: "activated" | "pending" | "failed" | "duplicate" | "ignored" | "error"; message?: string };

/** Asks the provider for the truth about a transaction and records the result. */
export async function settleTransaction(transactionId: string): Promise<Outcome> {
  const db = createAdminClient();
  const { data: tx } = await db.from("payment_transactions").select("id, provider, provider_ref, status").eq("id", transactionId).maybeSingle();
  if (!tx) return { status: "error", message: "Unknown transaction" };
  if (tx.status === "succeeded") return { status: "activated" };
  if (["failed", "refunded", "rejected"].includes(tx.status)) return { status: "ignored" };
  // "cancelled" is still checked: a student who starts paying twice may finish the first payment.
  const provider = getProvider(tx.provider);
  if (!provider || !provider.isConfigured()) return { status: "error", message: "Provider not available" };
  const v = await provider.verifyPayment({ transactionId: tx.id, providerRef: tx.provider_ref });
  if (v.status === "succeeded") {
    const { error } = await db.rpc("confirm_payment", { _tx_id: tx.id, _provider_ref: v.providerRef ?? tx.provider_ref, _amount: v.amount ?? null });
    if (error) {
      const short = error.message.includes("AMOUNT_MISMATCH");
      const closed = error.message.includes("ORDER_NOT_PAYABLE");
      // The bank has the money but the order could not be opened: the founder is told once.
      if (short || closed) await db.rpc("flag_payment_problem", { _tx_id: tx.id, _reason: short ? "The bank received less than the order total." : "The bank confirmed this payment, but the order was already cancelled. Refund it or open the order." });
      return { status: "error", message: short ? "Amount paid is less than the order total" : "Could not confirm" };
    }
    if (tx.status === "cancelled") {
      const { data: after } = await db.from("payment_transactions").select("status").eq("id", tx.id).maybeSingle();
      if (after?.status !== "succeeded") await db.rpc("flag_payment_problem", { _tx_id: tx.id, _reason: "The bank confirmed two payments for the same order. One of them should be refunded." });
    }
    return { status: "activated" };
  }
  if (v.status === "failed") {
    await db.rpc("fail_payment", { _tx_id: tx.id, _reason: v.reason ?? "The payment was declined." });
    return { status: "failed", message: v.reason };
  }
  return { status: "pending" };
}

/** Handles a provider webhook: authenticate, record once, then verify with the provider. */
export async function handleWebhook(providerId: string, headers: Headers, rawBody: string): Promise<{ httpStatus: number; outcome: Outcome }> {
  const provider = getProvider(providerId);
  if (!provider || !provider.isConfigured()) return { httpStatus: 404, outcome: { status: "error", message: "Unknown provider" } };
  const parsed = await provider.parseWebhook({ headers, rawBody });
  if (!parsed.ok) return { httpStatus: 400, outcome: { status: "error", message: parsed.message } };
  // Check the signature BEFORE storing anything (6 Dec 2026): an unsigned caller must not be able to
  // pre-register an event id and make the genuine notification look like a duplicate.
  if (!parsed.signatureValid) {
    console.warn("payment webhook: invalid signature", providerId);
    return { httpStatus: 401, outcome: { status: "error", message: "Invalid signature" } };
  }
  const db = createAdminClient();
  const ev = parsed.event;
  const { data: isNew } = await db.rpc("record_payment_event", {
    _provider: providerId, _event_id: ev.eventId, _type: ev.type, _payload: ev.payload as object,
    _signature_ok: true, _tx_id: ev.transactionId && /^[0-9a-f-]{36}$/i.test(ev.transactionId) ? ev.transactionId : null,
  });
  if (isNew === false) return { httpStatus: 200, outcome: { status: "duplicate" } };
  if (!ev.transactionId) return { httpStatus: 200, outcome: { status: "ignored" } };
  // Never act on the notification alone: ask the provider.
  const outcome = await settleTransaction(ev.transactionId);
  return { httpStatus: 200, outcome };
}

/** Re-checks gateway payments still pending after a few minutes (missed webhooks). */
export async function reconcilePending(): Promise<{ checked: number; activated: number; failed: number }> {
  const db = createAdminClient();
  const { data } = await db.from("payment_transactions").select("id, provider, status, created_at").in("status", ["initiated", "pending", "cancelled"]).neq("provider", "manual")
    .lt("created_at", new Date(Date.now() - 10 * 60 * 1000).toISOString()).gt("created_at", new Date(Date.now() - 3 * 86400000).toISOString()).order("created_at", { ascending: false }).limit(50);
  let activated = 0, failed = 0;
  for (const t of data ?? []) {
    // One payment the bank cannot answer for must not stop the others from being checked.
    const o: Outcome = await settleTransaction(t.id).catch(() => ({ status: "error" as const, message: "The bank did not answer" }));
    // Still not clear after a day: the founder is told once (the function never repeats itself).
    if ((o.status === "pending" || o.status === "error") && t.status !== "cancelled" && t.provider !== "sandbox" && Date.now() - new Date(t.created_at).getTime() > 86400000) {
      await db.rpc("flag_payment_problem", { _tx_id: t.id, _reason: "The bank has not confirmed or refused this payment after a day. Please check it with the bank." });
    }
    if (o.status === "activated") activated++;
    if (o.status === "failed") failed++;
  }
  return { checked: data?.length ?? 0, activated, failed };
}
