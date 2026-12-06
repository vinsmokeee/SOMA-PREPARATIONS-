import Anthropic from "@anthropic-ai/sdk";
import { describe, expect, it } from "vitest";
import { classifyAnthropicError } from "@/lib/ai/anthropic";
import { failureAction } from "@/lib/ai/failure";

// Builds the same error objects the Anthropic SDK throws (no network, no AI spend).
const api = (status: number, message: string) => Anthropic.APIError.generate(status, { type: "error", error: { type: "x", message } }, message, new Headers());

describe("AI provider failures", () => {
  it("recognises an empty credit balance and pauses the queue", () => {
    const e = api(400, "Your credit balance is too low to access the Anthropic API. Please go to Plans & Billing to upgrade or purchase credits.");
    expect(e).toBeInstanceOf(Anthropic.BadRequestError);
    const c = classifyAnthropicError(e);
    expect(c.reason).toBe("no_credit");
    expect(failureAction(c.reason)).toEqual({ retry: false, pause: "the AI account has run out of credit" });
  });
  it("pauses when the key is rejected", () => {
    expect(classifyAnthropicError(api(401, "invalid x-api-key")).reason).toBe("not_configured");
    expect(classifyAnthropicError(api(403, "permission denied")).reason).toBe("not_configured");
    expect(failureAction("not_configured").pause).toBeTruthy();
  });
  it("retries when the provider is busy, overloaded or unreachable", () => {
    for (const e of [api(429, "rate limited"), api(529, "Overloaded"), api(500, "internal"), new Anthropic.APIConnectionTimeoutError(), new Anthropic.APIConnectionError({ message: "reset" })]) {
      const c = classifyAnthropicError(e);
      expect(c.reason).toBe("unavailable");
      expect(failureAction(c.reason)).toEqual({ retry: true, pause: null });
    }
  });
  it("gives up (and refunds) when another try cannot help", () => {
    expect(failureAction("refused")).toEqual({ retry: false, pause: null });
    expect(failureAction("truncated")).toEqual({ retry: false, pause: null });
  });
  it("retries other errors a limited number of times", () => {
    expect(classifyAnthropicError(api(400, "messages: bad request")).reason).toBe("error");
    expect(classifyAnthropicError(new Error("socket hang up")).reason).toBe("error");
    expect(failureAction("error").retry).toBe(true);
    expect(failureAction("invalid_output").retry).toBe(true);
  });
});
