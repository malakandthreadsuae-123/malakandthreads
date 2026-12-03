import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { _resetCenturyTokenCache, addCenturyConsignment, centuryConfig, getCenturyConsignmentStatus, testCenturyConnection } from "@/lib/courier/century";
import { buildConsignmentRequest } from "@/lib/services/courier";

/**
 * Contract tests against Century Express's OFFICIAL integration documentation.
 * fetch is replaced by a mock in every test: no UAT or LIVE request is ever made.
 */
const DOC = "https://mobi.centuryexpress.me:9094";
const LIVE = `${DOC}/Ablii_Century_API_live/api`;
const UAT = `${DOC}/Ablii_Century_API_Int/api`;
// the 11 fields of the documented AddConsignmentAPI request body
const DOCUMENTED_FIELDS = ["Address", "BookingRefNo", "City", "ContactName", "ContactNumber", "Country", "Isdomestic", "MaterialCost", "Pieces", "SplInstruction", "Weight"];

type Call = { url: string; init: RequestInit };
let calls: Call[] = [];
const json = (b: unknown) => new Response(JSON.stringify(b), { status: 200, headers: { "content-type": "application/json" } });

function mockCentury() {
  const fetchMock = vi.fn(async (url: string, init: RequestInit = {}) => {
    calls.push({ url, init });
    if (url.endsWith("/Login/Login")) return json({ token: { access_token: "MOCK-TOKEN", Error: null } });
    if (url.includes("/AddConsignmentAPI")) return json("true, 75337954");
    if (url.includes("/getconsignmentstatus")) return json({ ConsignmnentDetails: { consignmentnumber: "75337954", ConsignmentStatus: "Booking" }, StatusList: [] });
    return new Response("not found", { status: 404 });
  });
  vi.stubGlobal("fetch", fetchMock);
  return fetchMock;
}
function useLiveConfig() {
  vi.stubEnv("CENTURY_API_ENV", "live");
  vi.stubEnv("CENTURY_LIVE_CONFIRMED", "true");
  vi.stubEnv("CENTURY_LIVE_USERNAME", "mock-live-user");
  vi.stubEnv("CENTURY_LIVE_PASSWORD", "mock-live-pass");
  vi.stubEnv("CENTURY_LIVE_BASE_URL", ""); // use the built-in default, which must equal the documented LIVE base
}
const headersOf = (c: Call) => c.init.headers as Record<string, string>;

describe("Century Express LIVE endpoints (documented URLs, mocked)", () => {
  beforeEach(() => {
    calls = [];
    _resetCenturyTokenCache();
    useLiveConfig();
  });
  afterEach(() => {
    vi.unstubAllEnvs();
    vi.unstubAllGlobals();
    _resetCenturyTokenCache();
  });

  it("uses exactly the documented LIVE base URL, different from UAT only by the path segment", () => {
    const c = centuryConfig();
    expect(c.ok && c.config.env).toBe("live");
    expect(c.ok && c.config.baseUrl).toBe(LIVE);
    vi.stubEnv("CENTURY_API_ENV", "uat");
    vi.stubEnv("CENTURY_UAT_USERNAME", "mock");
    vi.stubEnv("CENTURY_UAT_PASSWORD", "mock");
    vi.stubEnv("CENTURY_UAT_BASE_URL", "");
    const u = centuryConfig();
    expect(u.ok && u.config.baseUrl).toBe(UAT);
    expect(LIVE.replace("Ablii_Century_API_live", "Ablii_Century_API_Int")).toBe(UAT);
  });

  it("login: POST to the documented LIVE login URL with a JSON username/password body", async () => {
    const f = mockCentury();
    await testCenturyConnection();
    expect(calls).toHaveLength(1);
    expect(calls[0].url).toBe(`${LIVE}/Login/Login`);
    expect(calls[0].init.method).toBe("POST");
    expect(headersOf(calls[0])["Content-Type"]).toBe("application/json");
    expect(Object.keys(JSON.parse(String(calls[0].init.body))).sort()).toEqual(["password", "username"]);
    expect(headersOf(calls[0]).Authorization).toBeUndefined(); // login itself is unauthenticated
    expect(f).toHaveBeenCalledTimes(1);
  });

  it("add consignment: documented LIVE URL, POST, Bearer token, JSON content type, exactly the documented body fields", async () => {
    mockCentury();
    const payload = {
      BookingRefNo: "MT-TEST-1",
      ContactName: "Test Customer",
      ContactNumber: "971500000000",
      Address: "Test building, Test street",
      City: "Dubai",
      Weight: 1,
      Isdomestic: true,
      Pieces: 1,
      MaterialCost: 0,
      SplInstruction: "",
      Country: "UNITED ARAB EMIRATES",
    };
    const r = await addCenturyConsignment(payload);
    expect(r).toMatchObject({ consignmentNumber: "75337954", env: "live" });
    const add = calls.find((c) => c.url.includes("/AddConsignmentAPI"))!;
    expect(add.url).toBe(`${LIVE}/OperationAPI/AddConsignmentAPI`);
    expect(add.init.method).toBe("POST");
    expect(headersOf(add).Authorization).toBe("Bearer MOCK-TOKEN"); // "Bearer" + one space + token
    expect(headersOf(add)["Content-Type"]).toBe("application/json");
    expect(Object.keys(JSON.parse(String(add.init.body))).sort()).toEqual(DOCUMENTED_FIELDS);
    expect(calls.map((c) => c.url)[0]).toBe(`${LIVE}/Login/Login`); // login happens first
  });

  it("the booking builder produces exactly the documented field names", () => {
    const order = { orderNumber: "MT-TEST-2", fullName: "Test Customer", phone: "+971 50 000 0000", building: "B1", apartment: "12", street: "Street 1", area: "Area", city: "Dubai", emirate: "DUBAI", landmark: null } as never;
    const body = buildConsignmentRequest(order, { weightKg: 1.5, pieces: 2, materialCost: 0, isDomestic: true, city: "Dubai", specialInstruction: "note" });
    expect(Object.keys(body).sort()).toEqual(DOCUMENTED_FIELDS);
    expect(body).toMatchObject({ BookingRefNo: "MT-TEST-2", Country: "UNITED ARAB EMIRATES", Weight: 1.5, Pieces: 2, Isdomestic: true });
  });

  it("consignment status: documented LIVE URL with the three documented query parameters, GET, Bearer token", async () => {
    mockCentury();
    const t = await getCenturyConsignmentStatus("75337954");
    expect(t).toMatchObject({ consignmentNumber: "75337954", status: "Booking" });
    const st = calls.find((c) => c.url.includes("/getconsignmentstatus"))!;
    expect(st.url).toBe(`${LIVE}/OperationAPI/getconsignmentstatus?ConsignmentNumber=75337954&supplierawbno=&alternateconsignmentnumber=`);
    expect(st.init.method).toBe("GET");
    expect(headersOf(st).Authorization).toBe("Bearer MOCK-TOKEN");
  });

  it("every request goes to the mocked fetch and only to the documented LIVE paths (never UAT, never anywhere else)", async () => {
    const f = mockCentury();
    await addCenturyConsignment({ BookingRefNo: "MT-TEST-3", ContactName: "T", ContactNumber: "971500000000", Address: "A", City: "Dubai", Weight: 1, Isdomestic: true, Pieces: 1, MaterialCost: 0, SplInstruction: "", Country: "UNITED ARAB EMIRATES" });
    await getCenturyConsignmentStatus("75337954");
    expect(f).toHaveBeenCalledTimes(calls.length);
    for (const c of calls) {
      expect(c.url.startsWith(`${LIVE}/`)).toBe(true);
      expect(c.url).not.toContain("Ablii_Century_API_Int");
    }
    expect(calls.map((c) => c.url.split("?")[0].replace(LIVE, ""))).toEqual(["/Login/Login", "/OperationAPI/AddConsignmentAPI", "/OperationAPI/getconsignmentstatus"]);
  });
});
