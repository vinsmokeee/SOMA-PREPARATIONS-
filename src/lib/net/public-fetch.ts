import "server-only";
import { lookup as dnsLookup, type LookupAddress } from "node:dns";
import { request } from "node:https";
import type { LookupFunction } from "node:net";
import { Readable } from "node:stream";
import { isPrivateAddress } from "@/lib/imports/url";

/**
 * DNS lookup used for the real connection: the address is checked at the moment the socket connects, so a site
 * cannot answer "public" to an earlier check and "private" (e.g. 127.0.0.1) to the connection (DNS rebinding).
 * Refuses the whole answer if any address is private.
 */
export const publicOnlyLookup: LookupFunction = (hostname, options, callback) => {
  dnsLookup(hostname, { all: true, family: options.family ?? 0 }, (err, addresses: LookupAddress[]) => {
    if (err) return callback(err, "", 0);
    if (!addresses.length || addresses.some((a) => isPrivateAddress(a.address))) {
      const e = Object.assign(new Error("Address not public"), { code: "ENOTPUBLIC" }) as NodeJS.ErrnoException;
      return callback(e, "", 0);
    }
    if (options.all) return (callback as unknown as (e: null, a: LookupAddress[]) => void)(null, addresses);
    callback(null, addresses[0].address, addresses[0].family);
  });
};

const NULL_BODY = new Set([101, 204, 205, 304]);

/**
 * GET over HTTPS that only ever connects to public addresses (see publicOnlyLookup). Redirects are NOT followed:
 * the caller re-checks every hop, as before. Returns a standard Response.
 */
export function publicFetch(
  url: URL,
  opts: { headers: Record<string, string>; timeoutMs: number; lookup?: LookupFunction; ca?: string },
): Promise<Response> {
  if (url.protocol !== "https:") return Promise.reject(new Error("HTTPS only"));
  return new Promise((resolve, reject) => {
    const req = request(
      url,
      {
        method: "GET",
        headers: opts.headers,
        lookup: opts.lookup ?? publicOnlyLookup, // lookup and ca are overridden only by the unit test (local server)
        ca: opts.ca,
        signal: AbortSignal.timeout(opts.timeoutMs),
      },
      (res) => {
        const headers = new Headers();
        for (const [k, v] of Object.entries(res.headers)) {
          if (v === undefined) continue;
          for (const one of Array.isArray(v) ? v : [v]) headers.append(k, one);
        }
        const status = res.statusCode ?? 0;
        const body = NULL_BODY.has(status) ? null : (Readable.toWeb(res) as ReadableStream<Uint8Array>);
        if (!body) res.resume();
        resolve(new Response(body, { status, headers }));
      },
    );
    req.on("error", reject);
    req.end();
  });
}
