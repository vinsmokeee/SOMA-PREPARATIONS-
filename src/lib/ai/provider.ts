import type { z } from "zod";

/**
 * Provider-agnostic AI interface. Merit Guide's features depend only on this, so the
 * underlying AI company can change without touching question generation or
 * analysis code. Implementations live in server-only modules and read their
 * API keys from server environment variables.
 */
export type StructuredRequest<S extends z.ZodType> = {
  system: string;
  prompt: string;
  schema: S;
  /** Upper bound on generated tokens. */
  maxTokens?: number;
  /** Relative thinking/effort level; providers map it to their own setting. */
  effort?: "low" | "medium" | "high";
  /** Images sent before the prompt (e.g. photographed answer sheets), in order. */
  images?: AiImage[];
};

export type AiImage = { mediaType: "image/jpeg" | "image/png" | "image/webp"; base64: string };

export type StructuredResult<T> =
  | { ok: true; data: T; model: string; inputTokens: number; outputTokens: number; usedFallback: boolean }
  | { ok: false; reason: FailureReason; message: string; model?: string; inputTokens?: number; outputTokens?: number };

/**
 * Why an AI call failed. "no_credit" (account out of credit) and "not_configured" (key missing or rejected) need
 * the founder; "unavailable" (busy, overloaded, network, timeout) usually passes, so the work is retried later.
 */
export type FailureReason = "refused" | "invalid_output" | "truncated" | "error" | "not_configured" | "no_credit" | "unavailable";

export interface AiProvider {
  readonly name: string;
  readonly model: string;
  generateStructured<S extends z.ZodType>(req: StructuredRequest<S>): Promise<StructuredResult<z.infer<S>>>;
}
