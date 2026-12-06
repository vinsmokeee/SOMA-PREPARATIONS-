import "server-only";
import Anthropic from "@anthropic-ai/sdk";
import {
  APIConnectionError, APIError, AuthenticationError, InternalServerError, PermissionDeniedError, RateLimitError,
} from "@anthropic-ai/sdk/error";
import { betaZodOutputFormat } from "@anthropic-ai/sdk/helpers/beta/zod";
import type { z } from "zod";
import type { AiProvider, FailureReason, StructuredRequest, StructuredResult } from "./provider";

export const DEFAULT_ANTHROPIC_MODEL = "claude-opus-5-5";

/**
 * Claude via the official Anthropic SDK.
 *  - Structured outputs (Zod schema) so responses are machine-checkable.
 *  - Server-side refusal fallback ("default" routing) so a safety-classifier
 *    decline is retried on another Claude model instead of failing.
 *  - The API key is read from ANTHROPIC_API_KEY on the server only.
 */
export class AnthropicProvider implements AiProvider {
  readonly name = "anthropic";
  private client: Anthropic;

  constructor(readonly model: string = process.env.AI_MODEL || DEFAULT_ANTHROPIC_MODEL, opts: { timeoutMs?: number; maxRetries?: number } = {}) {
    this.client = new Anthropic({ timeout: opts.timeoutMs ?? 5 * 60 * 1000, maxRetries: opts.maxRetries ?? 2 });
  }

  async generateStructured<S extends z.ZodType>(req: StructuredRequest<S>): Promise<StructuredResult<z.infer<S>>> {
    try {
      const response = await this.client.beta.messages.parse({
        model: this.model,
        max_tokens: req.maxTokens ?? 16000,
        // Server-side refusal fallback is not offered for Haiku models.
        ...(this.model.includes("haiku") ? {} : { betas: ["server-side-fallback-2026-07-01"], fallbacks: "default" as const }),
        output_config: { effort: req.effort ?? "high", format: betaZodOutputFormat(req.schema) },
        system: req.system,
        messages: [{
          role: "user",
          content: [
            ...(req.images ?? []).map((img) => ({ type: "image" as const, source: { type: "base64" as const, media_type: img.mediaType, data: img.base64 } })),
            { type: "text" as const, text: req.prompt },
          ],
        }],
      });
      const usage = { model: response.model, inputTokens: response.usage.input_tokens, outputTokens: response.usage.output_tokens };
      if (response.stop_reason === "refusal") {
        return { ok: false, reason: "refused", message: "The AI model declined this request.", ...usage };
      }
      if (response.stop_reason === "max_tokens") {
        return { ok: false, reason: "truncated", message: "The AI response was cut off. Try fewer questions at a time.", ...usage };
      }
      const parsed = req.schema.safeParse(response.parsed_output);
      if (!parsed.success) {
        return { ok: false, reason: "invalid_output", message: "The AI response did not match the expected format.", ...usage };
      }
      const usedFallback = (response.usage.iterations ?? []).some((i: { type?: string }) => i.type === "fallback_message");
      return { ok: true, data: parsed.data, usedFallback, ...usage };
    } catch (e) {
      const failure = classifyAnthropicError(e);
      return { ok: false, ...failure };
    }
  }
}

/** Turns an SDK error into a reason the queue can act on (pause, retry later, or give up). */
export function classifyAnthropicError(e: unknown): { reason: FailureReason; message: string } {
  const text = e instanceof Error ? e.message : "";
  if (e instanceof APIError && /credit balance|billing|purchase credits/i.test(text)) {
    return { reason: "no_credit", message: "The AI account has run out of credit." };
  }
  if (e instanceof AuthenticationError || e instanceof PermissionDeniedError) {
    return { reason: "not_configured", message: "The AI provider rejected the API key." };
  }
  if (e instanceof RateLimitError) return { reason: "unavailable", message: "The AI provider is busy (rate limited). Try again in a minute." };
  if (e instanceof APIConnectionError) return { reason: "unavailable", message: "The AI provider could not be reached (network or timeout)." };
  if (e instanceof InternalServerError) return { reason: "unavailable", message: `The AI provider is having problems (${e.status ?? "5xx"}).` };
  if (e instanceof APIError) return { reason: "error", message: `AI provider error (${e.status ?? "network"}).` };
  // Keep a short reason so failures can be diagnosed from the AI jobs log.
  const why = e instanceof Error ? `${e.name}: ${e.message}`.slice(0, 160) : "unknown";
  return { reason: "error", message: `The AI request failed (${why}).` };
}
