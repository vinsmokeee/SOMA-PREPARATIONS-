/**
 * Private preview mode: when SITE_ACCESS_CODE is set, every page asks for the
 * code first. The browser keeps only a hash of the code in an http-only cookie.
 * Machine endpoints (/api/*: scheduler, payment webhooks) are not gated — they
 * have their own authentication.
 */
import { safeRedirectPath } from "@/lib/utils";

export const ACCESS_COOKIE = "soma_access";

/**
 * Cookie value for a correct code: an HMAC of the code keyed with a server-only
 * secret (SITE_ACCESS_SECRET, else the Supabase secret key), so a copied cookie
 * cannot be used to guess the code offline. Without any secret (local
 * development) it falls back to a plain hash.
 */
export async function accessToken(code: string, secret = process.env.SITE_ACCESS_SECRET || process.env.SUPABASE_SECRET_KEY || ""): Promise<string> {
  const enc = new TextEncoder();
  const message = enc.encode(`soma-preview:${code}`);
  let digest: ArrayBuffer;
  if (secret) {
    const key = await crypto.subtle.importKey("raw", enc.encode(secret), { name: "HMAC", hash: "SHA-256" }, false, ["sign"]);
    digest = await crypto.subtle.sign("HMAC", key, message);
  } else {
    digest = await crypto.subtle.digest("SHA-256", message);
  }
  return Array.from(new Uint8Array(digest), (b) => b.toString(16).padStart(2, "0")).join("");
}

/** Constant-time comparison of two cookie values (no early exit on the first difference). */
export function sameToken(a: string | undefined, b: string): boolean {
  if (typeof a !== "string" || a.length !== b.length) return false;
  let diff = 0;
  for (let i = 0; i < a.length; i++) diff |= a.charCodeAt(i) ^ b.charCodeAt(i);
  return diff === 0;
}

/** Paths reachable without the access code. */
export function isOpenPath(pathname: string): boolean {
  return pathname === "/access" || pathname.startsWith("/api/") || pathname === "/robots.txt";
}

/** Where to go after the code is entered: same-site paths only (rejects //host, /\host, control characters). */
export function safeNext(next: string | null | undefined): string {
  const path = safeRedirectPath(next, "/");
  return path.startsWith("/access") ? "/" : path;
}
