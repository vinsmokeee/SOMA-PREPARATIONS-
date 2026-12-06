import "server-only";

type Fetcher = (url: string, init: { method: string; body: URLSearchParams; signal: AbortSignal }) => Promise<{ json: () => Promise<unknown> }>;

/**
 * Checks the Turnstile answer sent with a form. Returns true (allowed) when Turnstile is not switched on
 * (no TURNSTILE_SECRET_KEY) and when Cloudflare cannot be reached (a Cloudflare outage must not stop students
 * signing up). Returns false only when the answer is missing or Cloudflare says it is not valid.
 */
export async function verifyTurnstile(formData: FormData, ip?: string, opts: { secret?: string; fetcher?: Fetcher } = {}): Promise<boolean> {
  const secret = opts.secret ?? process.env.TURNSTILE_SECRET_KEY;
  if (!secret) return true;
  const token = String(formData.get("cf-turnstile-response") ?? "");
  if (!token || token.length > 2048) return false;
  const body = new URLSearchParams({ secret, response: token });
  if (ip && ip !== "unknown") body.set("remoteip", ip);
  const ctl = new AbortController();
  const timer = setTimeout(() => ctl.abort(), 5000);
  try {
    const res = await (opts.fetcher ?? (fetch as unknown as Fetcher))("https://challenges.cloudflare.com/turnstile/v0/siteverify", { method: "POST", body, signal: ctl.signal });
    const data = (await res.json()) as { success?: boolean };
    return data.success === true;
  } catch {
    return true;
  } finally {
    clearTimeout(timer);
  }
}

export const TURNSTILE_MESSAGE = "Please complete the check below the form and try again.";
