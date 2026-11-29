import "server-only";

/**
 * Century Express courier API client (server-only).
 *
 * Implements ONLY what Century's documentation describes:
 *   1. POST  {base}/Login/Login                         → bearer token (valid ~90 days)
 *   2. POST  {base}/OperationAPI/AddConsignmentAPI      → "true, <consignment number>"
 *   3. GET   {base}/OperationAPI/getconsignmentstatus   → consignment details + status list
 *
 * Credentials and the token never leave the server and are never logged.
 * Production ("live") is used only when CENTURY_API_ENV=live AND CENTURY_LIVE_CONFIRMED=true.
 */

export type CenturyEnv = "uat" | "live";

const DEFAULT_BASE: Record<CenturyEnv, string> = {
  uat: "https://mobi.centuryexpress.me:9094/Ablii_Century_API_Int/api",
  live: "https://mobi.centuryexpress.me:9094/Ablii_Century_API_live/api",
};
const TOKEN_MAX_AGE_MS = 80 * 24 * 60 * 60 * 1000; // documented validity is 90 days — refresh a little early
const DEFAULT_TIMEOUT_MS = 20_000;

export type CenturyErrorCode =
  | "NOT_CONFIGURED"
  | "AUTH_FAILED"
  | "TIMEOUT"
  | "NETWORK"
  | "BAD_RESPONSE"
  | "REJECTED"
  | "NOT_FOUND";

export class CenturyError extends Error {
  constructor(
    public code: CenturyErrorCode,
    message: string,
    /** true when the request reached Century and its outcome is unknown (e.g. timeout after sending) */
    public uncertain = false,
  ) {
    super(message);
    this.name = "CenturyError";
  }
}

export type CenturyConfig = { env: CenturyEnv; baseUrl: string; username: string; password: string; timeoutMs: number };

/** Reads configuration from the environment. Returns a reason string instead of throwing so the admin UI can show it. */
export function centuryConfig(): { ok: true; config: CenturyConfig } | { ok: false; reason: string } {
  const raw = (process.env.CENTURY_API_ENV || "").trim().toLowerCase();
  if (!raw) return { ok: false, reason: "Century Express is not configured (CENTURY_API_ENV is empty)." };
  if (raw !== "uat" && raw !== "live") return { ok: false, reason: `CENTURY_API_ENV must be "uat" or "live".` };
  const env = raw as CenturyEnv;
  if (env === "live" && process.env.CENTURY_LIVE_CONFIRMED !== "true")
    return { ok: false, reason: "Live mode is locked. Set CENTURY_LIVE_CONFIRMED=true only after Century Express has issued and confirmed production credentials." };
  const P = env.toUpperCase();
  const username = (process.env[`CENTURY_${P}_USERNAME`] || "").trim();
  const password = process.env[`CENTURY_${P}_PASSWORD`] || "";
  if (!username || !password) return { ok: false, reason: `CENTURY_${P}_USERNAME / CENTURY_${P}_PASSWORD are not set.` };
  const baseUrl = (process.env[`CENTURY_${P}_BASE_URL`] || DEFAULT_BASE[env]).replace(/\/+$/, "");
  if (!/^https:\/\//i.test(baseUrl)) return { ok: false, reason: `CENTURY_${P}_BASE_URL must use https.` };
  const t = Number(process.env.CENTURY_TIMEOUT_MS);
  const timeoutMs = Number.isFinite(t) && t >= 3000 && t <= 120_000 ? t : DEFAULT_TIMEOUT_MS;
  return { ok: true, config: { env, baseUrl, username, password, timeoutMs } };
}

function requireConfig(): CenturyConfig {
  const c = centuryConfig();
  if (!c.ok) throw new CenturyError("NOT_CONFIGURED", c.reason);
  return c.config;
}

// ───────────── token cache (per server process; never sent to the browser) ─────────────
type CachedToken = { key: string; token: string; at: number };
let cached: CachedToken | null = null;
let inflight: { key: string; p: Promise<string> } | null = null;
const cacheKey = (c: CenturyConfig) => `${c.env}|${c.baseUrl}|${c.username}`;

/** Test hook — clears the in-memory token. */
export function _resetCenturyTokenCache() {
  cached = null;
  inflight = null;
}

async function request(c: CenturyConfig, url: string, init: RequestInit, sent: { value: boolean }): Promise<Response> {
  try {
    const res = await fetch(url, { ...init, redirect: "manual", cache: "no-store", signal: AbortSignal.timeout(c.timeoutMs) });
    sent.value = true;
    return res;
  } catch (e) {
    const name = (e as Error)?.name;
    if (name === "TimeoutError" || name === "AbortError")
      throw new CenturyError("TIMEOUT", `Century Express did not respond within ${Math.round(c.timeoutMs / 1000)} seconds.`, true);
    // Connection-level failure (DNS, TLS, refused): the request most likely never reached Century.
    throw new CenturyError("NETWORK", "Could not connect to Century Express. Please try again shortly.");
  }
}

/** 302 to an HTML login page (observed on UAT) or 401/403 means the bearer token was not accepted. */
const isAuthRejection = (res: Response) => res.status === 401 || res.status === 403 || (res.status >= 300 && res.status < 400);

async function login(c: CenturyConfig): Promise<string> {
  const res = await request(
    c,
    `${c.baseUrl}/Login/Login`,
    { method: "POST", headers: { "Content-Type": "application/json", Accept: "application/json" }, body: JSON.stringify({ username: c.username, password: c.password }) },
    { value: false },
  );
  let body: unknown;
  try {
    body = await res.json();
  } catch {
    throw new CenturyError("BAD_RESPONSE", `Century Express login returned an unreadable response (HTTP ${res.status}).`);
  }
  const tok = (body as { token?: { access_token?: unknown; Error?: unknown } })?.token;
  const access = typeof tok?.access_token === "string" ? tok.access_token.trim() : "";
  if (!res.ok || !access) {
    const why = typeof tok?.Error === "string" && tok.Error ? tok.Error : `HTTP ${res.status}`;
    throw new CenturyError("AUTH_FAILED", `Century Express login failed (${why}). Check the ${c.env.toUpperCase()} username and password.`);
  }
  return access;
}

/** Returns a valid token, logging in at most once concurrently. */
export async function getCenturyToken(forceRefresh = false): Promise<string> {
  const c = requireConfig();
  const key = cacheKey(c);
  if (!forceRefresh && cached && cached.key === key && Date.now() - cached.at < TOKEN_MAX_AGE_MS) return cached.token;
  if (inflight && inflight.key === key) return inflight.p;
  const p = login(c)
    .then((token) => {
      cached = { key, token, at: Date.now() };
      return token;
    })
    .finally(() => {
      if (inflight?.p === p) inflight = null;
    });
  inflight = { key, p };
  return p;
}

/** Performs an authenticated call; on token rejection it logs in again once and retries. */
async function authed(c: CenturyConfig, url: string, init: RequestInit, sent: { value: boolean }): Promise<Response> {
  for (let attempt = 0; attempt < 2; attempt++) {
    const token = await getCenturyToken(attempt > 0);
    const res = await request(c, url, { ...init, headers: { ...(init.headers as Record<string, string>), Authorization: `Bearer ${token}` } }, sent);
    if (!isAuthRejection(res)) return res;
    // A rejected token means Century did not process the request, so retrying is safe.
    sent.value = false;
    cached = null;
  }
  throw new CenturyError("AUTH_FAILED", "Century Express rejected the access token after a fresh login.");
}

// ───────────── Add consignment ─────────────
/** Field names exactly as documented by Century Express. */
export type CenturyConsignmentRequest = {
  BookingRefNo: string;
  ContactName: string;
  ContactNumber: string;
  Address: string;
  City: string;
  Weight: number;
  Isdomestic: boolean;
  Pieces: number;
  MaterialCost: number;
  SplInstruction: string;
  Country: string;
};

/** Parses the documented success reply `true, 75337954` (optionally JSON-quoted). */
export function parseAddConsignmentReply(text: string): { ok: true; consignmentNumber: string } | { ok: false; message: string } {
  let t = text.trim();
  if (t.startsWith('"')) {
    try {
      const v = JSON.parse(t);
      if (typeof v === "string") t = v.trim();
    } catch {
      /* keep raw */
    }
  }
  const m = /^true\s*,\s*([A-Za-z0-9-]{3,40})\s*$/i.exec(t);
  if (m) return { ok: true, consignmentNumber: m[1] };
  const reason = t.replace(/^false\s*,?\s*/i, "").replace(/<[^>]*>/g, " ").replace(/\s+/g, " ").trim().slice(0, 300);
  return { ok: false, message: reason || "Century Express did not return a consignment number." };
}

export async function addCenturyConsignment(payload: CenturyConsignmentRequest): Promise<{ consignmentNumber: string; env: CenturyEnv; raw: string }> {
  const c = requireConfig();
  const sent = { value: false };
  let res: Response;
  try {
    res = await authed(
      c,
      `${c.baseUrl}/OperationAPI/AddConsignmentAPI`,
      { method: "POST", headers: { "Content-Type": "application/json", Accept: "application/json, text/plain" }, body: JSON.stringify(payload) },
      sent,
    );
  } catch (e) {
    if (e instanceof CenturyError && e.code === "TIMEOUT") e.uncertain = true;
    throw e;
  }
  let raw = "";
  try {
    raw = await res.text();
  } catch {
    throw new CenturyError("BAD_RESPONSE", "Century Express accepted the request but the reply could not be read.", true);
  }
  if (res.status >= 500) throw new CenturyError("BAD_RESPONSE", `Century Express returned a server error (HTTP ${res.status}).`, true);
  const parsed = parseAddConsignmentReply(raw);
  if (!parsed.ok) {
    if (!res.ok) throw new CenturyError("REJECTED", `Century Express rejected the booking (HTTP ${res.status}): ${parsed.message}`);
    throw new CenturyError("REJECTED", `Century Express did not book the shipment: ${parsed.message}`);
  }
  return { consignmentNumber: parsed.consignmentNumber, env: c.env, raw: raw.slice(0, 200) };
}

// ───────────── Consignment status ─────────────
export type CenturyStatusEvent = { date: string | null; time: string | null; status: string | null; remark: string | null; depot: string | null };
export type CenturyTracking = {
  consignmentNumber: string;
  status: string | null;
  statusRemark: string | null;
  bookingDate: string | null;
  bookingTime: string | null;
  bookingNumber: string | null;
  originDepot: string | null;
  destinationDepot: string | null;
  totalWeight: number | null;
  receiver: string | null;
  deliveryDate: string | null;
  events: CenturyStatusEvent[];
};

const str = (v: unknown): string | null => (typeof v === "string" && v.trim() ? v.trim().slice(0, 300) : typeof v === "number" ? String(v) : null);
const num = (v: unknown): number | null => (typeof v === "number" && Number.isFinite(v) ? v : null);

/** Normalises the status reply. Century's key is spelled "ConsignmnentDetails"; tolerate the correct spelling too. */
export function parseConsignmentStatus(body: unknown, requested: string): CenturyTracking | null {
  if (!body || typeof body !== "object") return null;
  const b = body as Record<string, unknown>;
  const d = (b.ConsignmnentDetails ?? b.ConsignmentDetails) as Record<string, unknown> | null | undefined;
  if (!d || typeof d !== "object") return null;
  const list = Array.isArray(b.StatusList) ? (b.StatusList as Record<string, unknown>[]) : [];
  const events: CenturyStatusEvent[] = list
    .filter((e) => e && typeof e === "object")
    .slice(0, 50)
    .map((e) => ({ date: str(e.statusdate), time: str(e.statustime), status: str(e.consignmentstatus), remark: str(e.consignmentremark), depot: str(e.depotname) }));
  return {
    consignmentNumber: str(d.consignmentnumber) ?? requested,
    status: str(d.ConsignmentStatus) ?? events.at(-1)?.status ?? null,
    statusRemark: str(d.ConsignmentStatusRemark),
    bookingDate: str(d.bookingdate),
    bookingTime: str(d.bookingtime),
    bookingNumber: str(d.bookingnumber) ?? str(d.BookingRef_No),
    originDepot: str(d.OriginDepot),
    destinationDepot: str(d.DestinationDepot),
    totalWeight: num(d.totalweight),
    receiver: str(d.Receiver) ?? str(d.RecName),
    deliveryDate: str(d.Deliverydate),
    events,
  };
}

export async function getCenturyConsignmentStatus(consignmentNumber: string): Promise<CenturyTracking> {
  const c = requireConfig();
  if (!/^[A-Za-z0-9-]{3,40}$/.test(consignmentNumber)) throw new CenturyError("NOT_FOUND", "Invalid consignment number.");
  const q = new URLSearchParams({ ConsignmentNumber: consignmentNumber, supplierawbno: "", alternateconsignmentnumber: "" });
  const res = await authed(c, `${c.baseUrl}/OperationAPI/getconsignmentstatus?${q}`, { method: "GET", headers: { Accept: "application/json" } }, { value: false });
  if (!res.ok) throw new CenturyError("BAD_RESPONSE", `Century Express status request failed (HTTP ${res.status}).`);
  let body: unknown;
  try {
    body = await res.json();
  } catch {
    throw new CenturyError("BAD_RESPONSE", "Century Express returned an unreadable status response.");
  }
  const parsed = parseConsignmentStatus(body, consignmentNumber);
  if (!parsed) throw new CenturyError("NOT_FOUND", `Century Express returned no details for consignment ${consignmentNumber}.`);
  return parsed;
}

/** Login-only check for the admin "Test connection" button. */
export async function testCenturyConnection(): Promise<{ env: CenturyEnv; baseUrl: string }> {
  const c = requireConfig();
  await getCenturyToken(true);
  return { env: c.env, baseUrl: c.baseUrl };
}
