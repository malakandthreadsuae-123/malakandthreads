import "server-only";
import { z } from "zod";
import { prisma } from "@/lib/db";
import { ApiError } from "@/lib/api";
import { Prisma } from "@/generated/prisma/client";
import { isHomeCountry, emirateLabel, type OrderStatusValue } from "@/lib/constants";
import {
  addCenturyConsignment,
  centuryConfig,
  CenturyError,
  getCenturyConsignmentStatus,
  type CenturyConsignmentRequest,
  type CenturyEnv,
  type CenturyTracking,
} from "@/lib/courier/century";

export const CENTURY = "CENTURY";
export const CENTURY_LABEL = "Century Express";
export const CENTURY_COUNTRY = "UNITED ARAB EMIRATES";
/** Orders that may be handed to the courier. */
/** A courier can be booked only once the order is Packing Complete (status PACKED). */
export const COURIER_ELIGIBLE_STATUSES: OrderStatusValue[] = ["PACKED"];
/** A REQUESTING lock older than this is treated as "outcome unknown". */
const STALE_LOCK_MS = 3 * 60 * 1000;

/** What the admin confirms before booking. Values the order cannot supply (weight, material cost) are entered explicitly. */
export const centuryBookingSchema = z.object({
  weightKg: z.coerce.number().min(0.01, "Enter the parcel weight in kg").max(100, "Weight looks too high (max 100 kg)"),
  pieces: z.coerce.number().int("Whole number of parcels").min(1, "At least 1 parcel").max(50),
  materialCost: z.coerce.number().min(0, "Cannot be negative").max(100_000),
  isDomestic: z.boolean(),
  city: z.string().trim().min(2, "Enter the delivery city").max(60),
  specialInstruction: z.string().trim().max(300).optional().nullable(),
  /** Explicit admin confirmation to send again after an UNCERTAIN result. */
  confirmRetry: z.boolean().optional(),
});
export type CenturyBookingInput = z.infer<typeof centuryBookingSchema>;

type Actor = { id: string | null; name?: string };

function sanitizePhone(p: string) {
  return p.replace(/[^0-9]/g, "");
}

type OrderForBooking = Prisma.OrderGetPayload<{ include: { shipment: true } }>;

/** Builds the documented request from real order data; throws 422 with field errors when something essential is missing. */
export function buildConsignmentRequest(order: OrderForBooking, input: CenturyBookingInput): CenturyConsignmentRequest {
  const fields: Record<string, string> = {};
  const name = order.fullName.trim();
  const phone = sanitizePhone(order.phone);
  const address = [
    [order.building, order.apartment].filter(Boolean).join(", "),
    order.street,
    order.area,
    order.city,
    !order.emirate || order.city?.trim().toLowerCase() === emirateLabel(order.emirate).toLowerCase() ? "" : emirateLabel(order.emirate),
    order.landmark ? `Landmark: ${order.landmark}` : "",
  ]
    .map((s) => (s ?? "").trim())
    .filter(Boolean)
    .join(", ");
  if (!name) fields.fullName = "Customer name is missing on the order";
  if (phone.length < 7 || phone.length > 15) fields.phone = "Customer phone number is missing or invalid";
  if (!order.building?.trim() || !order.street?.trim() || !order.area?.trim()) fields.address = "Delivery address is incomplete (building, street and area are required)";
  if (Object.keys(fields).length) throw new ApiError(422, "ORDER_INCOMPLETE", "This order is missing information required by the courier", fields);
  return {
    BookingRefNo: order.orderNumber,
    ContactName: name.slice(0, 120),
    ContactNumber: phone,
    Address: address.slice(0, 500),
    City: input.city,
    Weight: Math.round(input.weightKg * 1000) / 1000,
    Isdomestic: input.isDomestic,
    Pieces: input.pieces,
    MaterialCost: Math.round(input.materialCost * 100) / 100,
    SplInstruction: (input.specialInstruction ?? "").slice(0, 300),
    Country: CENTURY_COUNTRY,
  };
}

/** Suggested values for the booking form (never sent automatically). */
export async function bookingDefaults(orderId: string) {
  const o = await prisma.order.findUnique({ where: { id: orderId }, include: { items: { select: { quantity: true, product: { select: { weightGrams: true } } } } } });
  if (!o) return null;
  const weights = o.items.map((i) => (i.product?.weightGrams ? i.product.weightGrams * i.quantity : null));
  const weightKg = weights.length && weights.every((w) => w !== null) ? Math.max(0.1, (weights as number[]).reduce((a, b) => a + b, 0) / 1000) : null;
  const codDue = o.paymentMethod === "COD" && o.paymentStatus !== "PAID" ? o.total / 100 : null;
  return { weightKg, city: o.emirate ? emirateLabel(o.emirate) : o.city, specialInstruction: o.deliveryInstructions ?? "", codDue };
}

/**
 * Automatic booking, run when an order is marked Packing Complete. Off unless CENTURY_AUTO_BOOK=true.
 * It sends one parcel with the order's own details; the amount to collect is the COD total (0 when already paid).
 * Weight comes from the products, otherwise from CENTURY_DEFAULT_WEIGHT_KG — it is never guessed.
 * Returns a message for the admin, or null when automatic booking does not apply. It never throws: a courier problem
 * must not undo the status change, and a failed or uncertain booking is never retried automatically.
 */
export async function autoBookCentury(orderId: string, actor: Actor): Promise<string | null> {
  if (process.env.CENTURY_AUTO_BOOK !== "true") return null;
  try {
    const order = await prisma.order.findUnique({ where: { id: orderId }, select: { country: true, shipment: { select: { consignmentNumber: true, bookingStatus: true } } } });
    if (!order || !isHomeCountry(order.country) || order.shipment?.consignmentNumber) return null;
    if (order.shipment?.bookingStatus === "UNCERTAIN" || order.shipment?.bookingStatus === "REQUESTING")
      return "Not sent to Century Express automatically: an earlier request may already have created a consignment. Check the courier panel.";
    const d = await bookingDefaults(orderId);
    if (!d) return null;
    const weightKg = d.weightKg ?? Number(process.env.CENTURY_DEFAULT_WEIGHT_KG);
    if (!(weightKg > 0)) return "Not sent to Century Express automatically: the parcel weight is unknown. Book it in the courier panel.";
    const s = await bookCenturyShipment(orderId, { weightKg, pieces: 1, materialCost: d.codDue ?? 0, isDomestic: true, city: d.city, specialInstruction: d.specialInstruction.slice(0, 300) }, actor);
    return `Sent to Century Express. Consignment number: ${s.consignmentNumber}${s.providerEnv === "uat" ? " (TEST environment — not a real shipment)" : ""}.`;
  } catch (e) {
    const detail = e instanceof ApiError ? [e.message, ...Object.values(e.fields ?? {})].join(" ") : errorText(e);
    return `The order is marked Packing Complete, but it was NOT sent to Century Express: ${detail}`.slice(0, 600);
  }
}

function errorText(e: unknown) {
  return (e instanceof Error ? e.message : "Unknown courier error").slice(0, 500);
}

/**
 * Books a Century Express consignment for an order — at most once.
 * A conditional update acts as a lock, so simultaneous clicks/tabs cannot create two consignments.
 */
export async function bookCenturyShipment(orderId: string, rawInput: unknown, actor: Actor) {
  const cfg = centuryConfig();
  if (!cfg.ok) throw new ApiError(400, "COURIER_NOT_CONFIGURED", cfg.reason);
  const input = centuryBookingSchema.parse(rawInput);

  const order = await prisma.order.findUnique({ where: { id: orderId }, include: { shipment: true } });
  if (!order) throw new ApiError(404, "NOT_FOUND", "Order not found");
  if (!isHomeCountry(order.country))
    throw new ApiError(409, "NOT_ELIGIBLE", "Century Express booking is for deliveries inside the UAE. Arrange international shipping separately.");
  if (!COURIER_ELIGIBLE_STATUSES.includes(order.status as OrderStatusValue))
    throw new ApiError(409, "NOT_ELIGIBLE", "A courier can be booked only after the order is marked Packing Complete. Confirm and pack the order first.");
  if (order.paymentMethod === "STRIPE" && order.paymentStatus !== "PAID")
    throw new ApiError(409, "NOT_ELIGIBLE", "Online payment has not been confirmed for this order.");

  const s = order.shipment;
  if (s?.consignmentNumber) throw new ApiError(409, "ALREADY_BOOKED", `This order already has consignment ${s.consignmentNumber}.`);
  const stale = s?.bookingStatus === "REQUESTING" && (!s.bookingRequestedAt || Date.now() - s.bookingRequestedAt.getTime() > STALE_LOCK_MS);
  if (s?.bookingStatus === "REQUESTING" && !stale) throw new ApiError(409, "IN_PROGRESS", "A booking request for this order is already in progress.");
  if ((s?.bookingStatus === "UNCERTAIN" || stale) && !input.confirmRetry)
    throw new ApiError(409, "UNCERTAIN", "The previous request may already have created a consignment. Check with Century Express (or link the consignment number) before sending again.");

  const payload = buildConsignmentRequest(order, input);

  // ── acquire lock ──
  try {
    await prisma.shipment.create({ data: { orderId } });
  } catch (e) {
    if (!(e instanceof Prisma.PrismaClientKnownRequestError && e.code === "P2002")) throw e;
  }
  const retryable: Prisma.ShipmentWhereInput[] = [{ bookingStatus: null }, { bookingStatus: "FAILED" }];
  if (input.confirmRetry) retryable.push({ bookingStatus: "UNCERTAIN" }, { bookingStatus: "REQUESTING", bookingRequestedAt: { lt: new Date(Date.now() - STALE_LOCK_MS) } });
  const lock = await prisma.shipment.updateMany({
    where: { orderId, consignmentNumber: null, OR: retryable },
    data: {
      bookingStatus: "REQUESTING",
      bookingRequestedAt: new Date(),
      bookingAttempts: { increment: 1 },
      provider: CENTURY,
      providerEnv: cfg.config.env,
      bookingPayload: payload as unknown as Prisma.InputJsonValue,
      lastError: null,
      lastErrorAt: null,
    },
  });
  if (lock.count !== 1) throw new ApiError(409, "IN_PROGRESS", "This order is already being booked or has been booked. Refresh the page.");

  // ── call Century ──
  let result: Awaited<ReturnType<typeof addCenturyConsignment>>;
  try {
    result = await addCenturyConsignment(payload);
  } catch (e) {
    const uncertain = e instanceof CenturyError && e.uncertain;
    const code = e instanceof CenturyError ? e.code : "UNKNOWN";
    console.warn(`[century] booking failed order=${order.orderNumber} code=${code} uncertain=${uncertain}`);
    await prisma.shipment.update({
      where: { orderId },
      data: { bookingStatus: uncertain ? "UNCERTAIN" : "FAILED", lastError: errorText(e), lastErrorAt: new Date() },
    });
    if (e instanceof CenturyError)
      throw new ApiError(e.code === "NOT_CONFIGURED" ? 400 : 502, `COURIER_${e.code}`, uncertain ? `${e.message} The consignment may still have been created — check with Century Express before retrying.` : e.message);
    throw e;
  }

  // ── save ──
  try {
    const shipment = await prisma.shipment.update({
      where: { orderId },
      data: {
        bookingStatus: "BOOKED",
        consignmentNumber: result.consignmentNumber,
        bookedAt: new Date(),
        providerEnv: result.env,
        courier: CENTURY_LABEL,
        trackingNumber: result.consignmentNumber,
        lastError: null,
        lastErrorAt: null,
      },
    });
    await prisma.orderNote.create({
      data: { orderId, note: `${CENTURY_LABEL} consignment ${result.consignmentNumber} booked${result.env === "uat" ? " (UAT test environment)" : ""}.`, userId: actor.id, authorName: actor.name ?? "System" },
    });
    return shipment;
  } catch (e) {
    // Century booked it but we could not store it (e.g. number already linked to another order). Never lose the number.
    console.error(`[century] booked but not saved order=${order.orderNumber}`, (e as Error)?.message);
    await prisma.shipment
      .update({ where: { orderId }, data: { bookingStatus: "UNCERTAIN", lastError: `Century returned consignment ${result.consignmentNumber} but it could not be saved: ${errorText(e)}`.slice(0, 500), lastErrorAt: new Date() } })
      .catch(() => {});
    throw new ApiError(500, "COURIER_SAVE_FAILED", `Century returned consignment ${result.consignmentNumber}, but it could not be saved. Note this number and contact support.`);
  }
}

function trackingJson(t: CenturyTracking) {
  return t as unknown as Prisma.InputJsonValue;
}

/** Fetches the latest status for the order's consignment and stores it. */
export async function trackCenturyShipment(orderId: string) {
  const s = await prisma.shipment.findUnique({ where: { orderId } });
  if (!s?.consignmentNumber || s.provider !== CENTURY) throw new ApiError(409, "NOT_BOOKED", "This order has no Century Express consignment yet.");
  const cfg = centuryConfig();
  if (!cfg.ok) throw new ApiError(400, "COURIER_NOT_CONFIGURED", cfg.reason);
  if (s.providerEnv && s.providerEnv !== cfg.config.env)
    throw new ApiError(409, "ENV_MISMATCH", `This consignment was booked in the ${s.providerEnv.toUpperCase()} environment but the store is now using ${cfg.config.env.toUpperCase()}.`);
  try {
    const t = await getCenturyConsignmentStatus(s.consignmentNumber);
    return await prisma.shipment.update({
      where: { orderId },
      data: { courierStatus: t.status?.slice(0, 80) ?? null, courierStatusRemark: t.statusRemark?.slice(0, 500) ?? null, trackingData: trackingJson(t), lastTrackedAt: new Date(), lastError: null, lastErrorAt: null },
    });
  } catch (e) {
    const code = e instanceof CenturyError ? e.code : "UNKNOWN";
    console.warn(`[century] tracking failed consignment=${s.consignmentNumber} code=${code}`);
    await prisma.shipment.update({ where: { orderId }, data: { lastError: `Tracking: ${errorText(e)}`.slice(0, 500), lastErrorAt: new Date() } });
    if (e instanceof CenturyError) throw new ApiError(e.code === "NOT_FOUND" ? 404 : 502, `COURIER_${e.code}`, e.message);
    throw e;
  }
}

/**
 * Links a consignment that already exists at Century (e.g. after an UNCERTAIN timeout) instead of booking again.
 * The number is verified with the status API and must carry this order's booking reference when Century reports one.
 */
export async function linkCenturyConsignment(orderId: string, consignmentNumber: string, actor: Actor) {
  const num = consignmentNumber.trim();
  if (!/^[A-Za-z0-9-]{3,40}$/.test(num)) throw new ApiError(422, "VALIDATION_ERROR", "Enter a valid consignment number", { consignmentNumber: "Invalid consignment number" });
  const cfg = centuryConfig();
  if (!cfg.ok) throw new ApiError(400, "COURIER_NOT_CONFIGURED", cfg.reason);
  const order = await prisma.order.findUnique({ where: { id: orderId }, include: { shipment: true } });
  if (!order) throw new ApiError(404, "NOT_FOUND", "Order not found");
  if (order.shipment?.consignmentNumber) throw new ApiError(409, "ALREADY_BOOKED", `This order already has consignment ${order.shipment.consignmentNumber}.`);
  if (order.shipment?.bookingStatus === "REQUESTING" && order.shipment.bookingRequestedAt && Date.now() - order.shipment.bookingRequestedAt.getTime() < STALE_LOCK_MS)
    throw new ApiError(409, "IN_PROGRESS", "A booking request for this order is in progress. Wait a moment and refresh.");
  const other = await prisma.shipment.findUnique({ where: { consignmentNumber: num } });
  if (other) throw new ApiError(409, "IN_USE", "This consignment number is already linked to another order.");

  let t: CenturyTracking;
  try {
    t = await getCenturyConsignmentStatus(num);
  } catch (e) {
    if (e instanceof CenturyError) throw new ApiError(e.code === "NOT_FOUND" ? 404 : 502, `COURIER_${e.code}`, `Could not verify the consignment: ${e.message}`);
    throw e;
  }
  if (t.bookingNumber && t.bookingNumber !== order.orderNumber)
    throw new ApiError(409, "REF_MISMATCH", `Consignment ${num} belongs to booking reference ${t.bookingNumber}, not ${order.orderNumber}.`);

  const now = new Date();
  const data = {
    provider: CENTURY,
    providerEnv: cfg.config.env,
    bookingStatus: "BOOKED" as const,
    consignmentNumber: num,
    bookedAt: now,
    courier: CENTURY_LABEL,
    trackingNumber: num,
    courierStatus: t.status?.slice(0, 80) ?? null,
    courierStatusRemark: t.statusRemark?.slice(0, 500) ?? null,
    trackingData: trackingJson(t),
    lastTrackedAt: now,
    lastError: null,
    lastErrorAt: null,
  };
  const shipment = await prisma.shipment.upsert({ where: { orderId }, create: { orderId, ...data }, update: data });
  await prisma.orderNote.create({ data: { orderId, note: `${CENTURY_LABEL} consignment ${num} linked manually (verified with Century).`, userId: actor.id, authorName: actor.name ?? "System" } });
  return shipment;
}

/** Customer-safe projection — no payloads, errors or raw courier data. */
/** The Century environment this store is currently running in (null when not configured or LIVE is still locked). */
export function storeCenturyEnv(): CenturyEnv | null {
  const c = centuryConfig();
  return c.ok ? c.config.env : null;
}

/**
 * A UAT consignment is test data. Customers must never see it as real delivery information, so it is hidden
 * unless the store itself is running in UAT (local testing). In LIVE, or when Century is not configured, it is hidden.
 */
export function isTestConsignmentHiddenFromCustomers(providerEnv: string | null | undefined, storeEnv: CenturyEnv | null): boolean {
  return providerEnv === "uat" && storeEnv !== "uat";
}

/** Prisma filter for shipments belonging to one environment (rows that never reached Century have no environment and count as UAT/test). */
export function envShipmentFilter(env: CenturyEnv): Prisma.ShipmentWhereInput {
  return env === "live" ? { providerEnv: "live" } : { OR: [{ providerEnv: "uat" }, { providerEnv: null }] };
}

export function publicCourierInfo(s: { provider: string | null; providerEnv: string | null; bookingStatus: string | null; consignmentNumber: string | null; courierStatus: string | null; lastTrackedAt: Date | null } | null | undefined) {
  if (!s || s.provider !== CENTURY || s.bookingStatus !== "BOOKED" || !s.consignmentNumber) return null;
  if (isTestConsignmentHiddenFromCustomers(s.providerEnv, storeCenturyEnv())) return null;
  return { provider: CENTURY_LABEL, consignmentNumber: s.consignmentNumber, status: s.courierStatus, updatedAt: s.lastTrackedAt };
}

/** Dashboard numbers for the Courier section, for ONE environment (LIVE numbers never include UAT test bookings). "Delivered" counts only statuses Century itself reported as "Delivered". */
export async function courierStats(env: CenturyEnv) {
  const base: Prisma.ShipmentWhereInput = { provider: CENTURY, AND: [envShipmentFilter(env)] };
  const [total, booked, failed, uncertain, requesting, delivered, statuses] = await Promise.all([
    prisma.shipment.count({ where: base }),
    prisma.shipment.count({ where: { ...base, bookingStatus: "BOOKED" } }),
    prisma.shipment.count({ where: { ...base, bookingStatus: "FAILED" } }),
    prisma.shipment.count({ where: { ...base, bookingStatus: "UNCERTAIN" } }),
    prisma.shipment.count({ where: { ...base, bookingStatus: "REQUESTING" } }),
    prisma.shipment.count({ where: { ...base, bookingStatus: "BOOKED", courierStatus: "Delivered" } }),
    prisma.shipment.groupBy({ by: ["courierStatus"], where: { ...base, bookingStatus: "BOOKED" }, _count: { _all: true } }),
  ]);
  const awaiting = await prisma.order.count({
    where: {
      status: { in: COURIER_ELIGIBLE_STATUSES },
      NOT: { paymentMethod: "STRIPE", paymentStatus: { not: "PAID" } },
      OR: [{ shipment: null }, { shipment: { consignmentNumber: null } }],
    },
  });
  return {
    total,
    booked,
    failed,
    uncertain,
    requesting,
    delivered,
    awaiting,
    byStatus: statuses.map((r) => ({ status: r.courierStatus ?? "Not tracked yet", count: r._count._all })).sort((a, b) => b.count - a.count),
  };
}

// ───────────── Confirm order (does NOT book a courier) ─────────────

/**
 * Admin "Confirm order": only confirms the order through the normal status rules (stock, payment, transitions,
 * customer email). It never contacts Century Express. A courier is booked later, by an explicit admin action,
 * once the order is marked Packing Complete (PACKED) — see bookCenturyShipment.
 * Idempotent: confirming an order that is already past Pending changes nothing.
 */
export async function confirmOrder(
  orderId: string,
  opts: { notifyCustomer: boolean },
  actor: Actor,
  updateStatus: (orderId: string, upd: { status: "CONFIRMED"; notifyCustomer: boolean; note?: string | null }, actor: Actor) => Promise<unknown>,
): Promise<{ confirmed: boolean; alreadyConfirmed: boolean }> {
  const order = await prisma.order.findUnique({ where: { id: orderId }, select: { status: true } });
  if (!order) throw new ApiError(404, "NOT_FOUND", "Order not found");
  if (order.status === "PENDING") {
    try {
      await updateStatus(orderId, { status: "CONFIRMED", notifyCustomer: opts.notifyCustomer }, actor);
    } catch (e) {
      // A simultaneous confirm (double click, two tabs) can lose the race for the order: that is fine if the order is confirmed now.
      const lost = e instanceof ApiError && ["INVALID_TRANSITION", "CONFLICT", "STATUS_CHANGED"].includes(e.code);
      const now = lost ? await prisma.order.findUnique({ where: { id: orderId }, select: { status: true } }) : null;
      if (!now || now.status === "PENDING" || now.status === "CANCELLED" || now.status === "REFUNDED") throw e;
      return { confirmed: true, alreadyConfirmed: true };
    }
    return { confirmed: true, alreadyConfirmed: false };
  }
  if (["CONFIRMED", "PROCESSING", "PACKED", "SHIPPED", "OUT_FOR_DELIVERY", "DELIVERED"].includes(order.status)) return { confirmed: true, alreadyConfirmed: true };
  throw new ApiError(409, "INVALID_TRANSITION", `This order is ${order.status.toLowerCase().replace(/_/g, " ")} and cannot be confirmed.`);
}

// ───────────── Discard a UAT test booking ─────────────

/**
 * Clears a UAT (test) booking from an order so it can be booked again, for example in LIVE.
 *  • Only shipments tagged "uat" can be discarded. LIVE shipments (and anything without an environment tag) are always refused.
 *  • Nothing is deleted: the shipment row stays.
 *  • Everything happens in ONE database transaction, in this order: (1) the complete shipment snapshot is written to the
 *    audit log, (2) the booking fields are cleared, (3) an order note is added. If any step fails — including the audit
 *    write — the whole transaction rolls back and the shipment is left exactly as it was.
 *  • The clearing is a conditional update, so a concurrent booking or discard cannot be overwritten.
 */
export async function discardUatTestBooking(orderId: string, actor: Actor, ip: string | null = null) {
  return prisma.$transaction(async (tx) => {
    const order = await tx.order.findUnique({ where: { id: orderId }, select: { id: true, orderNumber: true, shipment: true } });
    if (!order) throw new ApiError(404, "NOT_FOUND", "Order not found");
    const s = order.shipment;
    if (!s || s.provider !== CENTURY || !s.bookingStatus) throw new ApiError(409, "NO_BOOKING", "This order has no Century Express booking to discard.");
    if (s.providerEnv !== "uat") throw new ApiError(409, "NOT_UAT", "Only UAT test bookings can be discarded. Live courier shipments are never discarded.");
    const stale = !s.bookingRequestedAt || Date.now() - s.bookingRequestedAt.getTime() > STALE_LOCK_MS;
    if (s.bookingStatus === "REQUESTING" && !stale) throw new ApiError(409, "IN_PROGRESS", "A booking request for this order is in progress. Try again in a few minutes.");

    const snapshot = {
      orderNumber: order.orderNumber,
      providerEnv: s.providerEnv,
      bookingStatus: s.bookingStatus,
      consignmentNumber: s.consignmentNumber,
      trackingNumber: s.trackingNumber,
      courier: s.courier,
      bookingAttempts: s.bookingAttempts,
      bookingRequestedAt: s.bookingRequestedAt,
      bookedAt: s.bookedAt,
      courierStatus: s.courierStatus,
      courierStatusRemark: s.courierStatusRemark,
      lastTrackedAt: s.lastTrackedAt,
      lastError: s.lastError,
      lastErrorAt: s.lastErrorAt,
      bookingPayload: s.bookingPayload,
      trackingData: s.trackingData,
    };
    // 1. preserve the full snapshot BEFORE anything is cleared (a failure here rolls everything back)
    await tx.adminAuditLog.create({
      data: { userId: actor.id, action: "order.courier_discard_uat", entity: "order", entityId: orderId, details: JSON.parse(JSON.stringify(snapshot)), ip },
    });
    // 2. clear the booking fields
    const cleared = await tx.shipment.updateMany({
      where: { orderId, provider: CENTURY, providerEnv: "uat", bookingStatus: s.bookingStatus, consignmentNumber: s.consignmentNumber },
      data: {
        provider: null,
        providerEnv: null,
        bookingStatus: null,
        consignmentNumber: null,
        bookingPayload: Prisma.DbNull,
        bookingRequestedAt: null,
        bookedAt: null,
        bookingAttempts: 0,
        courierStatus: null,
        courierStatusRemark: null,
        trackingData: Prisma.DbNull,
        lastTrackedAt: null,
        lastError: null,
        lastErrorAt: null,
        // the booking copied these onto the shipment; clear them only when they are still the booking's values
        ...(s.consignmentNumber && s.trackingNumber === s.consignmentNumber ? { trackingNumber: null } : {}),
        ...(s.courier === CENTURY_LABEL ? { courier: null } : {}),
      },
    });
    if (cleared.count !== 1) throw new ApiError(409, "CHANGED", "This booking changed while you were discarding it. Refresh the page and check again.");
    // 3. order note
    await tx.orderNote.create({
      data: { orderId, note: `UAT TEST booking discarded${s.consignmentNumber ? ` (consignment ${s.consignmentNumber})` : ""}. It was a test, not a real shipment. The order can now be booked again.`, userId: actor.id, authorName: actor.name ?? "System" },
    });
    return snapshot;
  });
}
