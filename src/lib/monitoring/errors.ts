/**
 * Server error and CSP-report recording (production phase 5). Only what helps fix a bug is kept: the page path
 * without its query string, the error type and a cleaned message. E-mail addresses, long numbers and tokens are
 * masked, and no headers, cookies, IP addresses or user ids are stored. Recording never throws.
 */
export type ErrorRow = {
  _source: "server" | "csp";
  _route: string | null;
  _method: string | null;
  _route_type: string | null;
  _digest: string | null;
  _message: string | null;
};

type RpcClient = { rpc: (fn: string, args: Record<string, unknown>) => PromiseLike<{ error: unknown }> };

/** Masks personal data and secrets in a message. */
export function scrub(text: string): string {
  return text
    .replace(/[\w.+-]+@[\w-]+(\.[\w-]+)+/g, "[email]")
    .replace(/\b(eyJ[\w-]+\.[\w-]+\.[\w-]+)\b/g, "[token]")
    .replace(/\b(sk|pk|sb)[_-][\w-]{10,}\b/gi, "[key]")
    .replace(/\b\d{6,}\b/g, "[number]")
    .slice(0, 500);
}

/** Path only: no query string or fragment (they can hold codes and tokens). */
export function pathOnly(path: string | undefined | null): string | null {
  if (!path) return null;
  try {
    return new URL(path, "http://x").pathname.slice(0, 200);
  } catch {
    return null;
  }
}

export function serverErrorRow(
  err: unknown,
  request: { path?: string; method?: string } | undefined,
  context: { routeType?: string; routePath?: string } | undefined,
): ErrorRow | null {
  const digest = typeof err === "object" && err !== null && "digest" in err ? String((err as { digest: unknown }).digest) : null;
  // Redirects and "not found" are normal control flow in Next.js, not errors.
  if (digest && /^NEXT_(REDIRECT|NOT_FOUND|HTTP_ERROR_FALLBACK)/.test(digest)) return null;
  const name = err instanceof Error ? err.name : "Error";
  const message = err instanceof Error ? err.message : String(err);
  return {
    _source: "server",
    _route: context?.routePath?.slice(0, 200) || pathOnly(request?.path),
    _method: request?.method?.slice(0, 10) ?? null,
    _route_type: context?.routeType ?? null,
    _digest: digest ? digest.slice(0, 100) : null,
    _message: scrub(`${name}: ${message}`),
  };
}

/** Reads one browser CSP report (old `application/csp-report` or new Reporting API format). */
export function cspReportRows(body: unknown): ErrorRow[] {
  const items: Record<string, unknown>[] = [];
  if (Array.isArray(body)) {
    for (const r of body.slice(0, 10)) {
      if (r && typeof r === "object" && (r as { type?: unknown }).type === "csp-violation") {
        const b = (r as { body?: unknown }).body;
        if (b && typeof b === "object") items.push(b as Record<string, unknown>);
      }
    }
  } else if (body && typeof body === "object" && "csp-report" in body) {
    const b = (body as Record<string, unknown>)["csp-report"];
    if (b && typeof b === "object") items.push(b as Record<string, unknown>);
  }
  return items.map((r) => {
    const s = (k: string) => (typeof r[k] === "string" ? (r[k] as string) : "");
    const directive = s("effectiveDirective") || s("effective-directive") || s("violated-directive") || "unknown";
    const blocked = s("blockedURL") || s("blocked-uri") || "unknown";
    let what = blocked;
    try {
      if (/^https?:/.test(blocked)) what = new URL(blocked).origin;
    } catch {
      /* keep as is */
    }
    return {
      _source: "csp" as const,
      _route: pathOnly(s("documentURL") || s("document-uri")),
      _method: null,
      _route_type: null,
      _digest: null,
      _message: scrub(`${directive.split(" ")[0]} blocked ${what.slice(0, 120)}`),
    };
  });
}

export async function recordError(db: RpcClient, row: ErrorRow): Promise<void> {
  try {
    await db.rpc("log_app_error", row);
  } catch {
    // Monitoring must never break a page.
  }
}
