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
  type CenturyTracking,
} from "@/lib/courier/century";

export const CENTURY = "CENTURY";
export const CENTURY_LABEL = "Century Express";
export const CENTURY_COUNTRY = "UNITED ARAB EMIRATES";
/** Orders that may be handed to the courier. */
export const COURIER_ELIGIBLE_STATUSES: OrderStatusValue[] = ["CONFIRMED", "PROCESSING", "PACKED", "SHIPPED"];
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
    throw new ApiError(409, "NOT_ELIGIBLE", "Only confirmed, processing, packed or shipped orders can be booked with the courier. Confirm the order first.");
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
export function publicCourierInfo(s: { provider: string | null; bookingStatus: string | null; consignmentNumber: string | null; courierStatus: string | null; lastTrackedAt: Date | null } | null | undefined) {
  if (!s || s.provider !== CENTURY || s.bookingStatus !== "BOOKED" || !s.consignmentNumber) return null;
  return { provider: CENTURY_LABEL, consignmentNumber: s.consignmentNumber, status: s.courierStatus, updatedAt: s.lastTrackedAt };
}

/** Dashboard numbers for the Courier section. "Delivered" counts only statuses Century itself reported as "Delivered". */
export async function courierStats() {
  const base = { provider: CENTURY };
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

// ───────────── Confirm order + automatic Century booking ─────────────

/** Courier details the admin confirms in the "Confirm order" dialog (no retry flag: automatic booking never re-sends). */
export const confirmCourierSchema = centuryBookingSchema.omit({ confirmRetry: true });

export type ConfirmBookingResult =
  | { status: "BOOKED"; consignmentNumber: string; env: string | null; alreadyBooked: boolean }
  | { status: "FAILED"; message: string; fields?: Record<string, string> }
  | { status: "UNKNOWN"; message: string }
  | { status: "IN_PROGRESS"; message: string }
  | { status: "SKIPPED"; message: string };

/** Why this order cannot be booked automatically right now (null = it can). Mirrors bookCenturyShipment's own checks. */
export function autoBookingBlocker(order: { country: string; paymentMethod: string; paymentStatus: string }): string | null {
  const cfg = centuryConfig();
  if (!cfg.ok) return `Century Express is not configured: ${cfg.reason}`;
  if (!isHomeCountry(order.country)) return "International order — Century Express delivers inside the UAE only. Arrange international shipping separately.";
  if (order.paymentMethod === "STRIPE" && order.paymentStatus !== "PAID") return "Online payment has not been confirmed for this order.";
  return null;
}

/**
 * Admin "Confirm order": (1) confirms the order through the normal status rules (stock, payment, transitions,
 * customer email), then (2) books Century Express ONCE through the existing locked booking flow.
 *  • Repeating it never creates a second consignment (existing consignment is returned, a running request is reported).
 *  • A timeout / unclear reply is stored as UNCERTAIN and is NEVER retried automatically.
 *  • A failed booking leaves the order Confirmed and reports Century's reason.
 */
export async function confirmOrderAndBook(
  orderId: string,
  courier: z.infer<typeof confirmCourierSchema> | null,
  opts: { notifyCustomer: boolean },
  actor: Actor,
  updateStatus: (orderId: string, upd: { status: "CONFIRMED"; notifyCustomer: boolean; note?: string | null }, actor: Actor) => Promise<unknown>,
): Promise<{ confirmed: boolean; alreadyConfirmed: boolean; booking: ConfirmBookingResult }> {
  const order = await prisma.order.findUnique({ where: { id: orderId }, include: { shipment: true } });
  if (!order) throw new ApiError(404, "NOT_FOUND", "Order not found");

  // ── 1. confirm (idempotent: an already-confirmed order is not changed again) ──
  let alreadyConfirmed = false;
  if (order.status === "PENDING") {
    await updateStatus(orderId, { status: "CONFIRMED", notifyCustomer: opts.notifyCustomer }, actor);
  } else if (COURIER_ELIGIBLE_STATUSES.includes(order.status as OrderStatusValue)) {
    alreadyConfirmed = true;
  } else {
    throw new ApiError(409, "INVALID_TRANSITION", `This order is ${order.status.toLowerCase().replace(/_/g, " ")} and cannot be confirmed.`);
  }

  // ── 2. book (never more than once) ──
  const fresh = await prisma.shipment.findUnique({ where: { orderId } });
  if (fresh?.consignmentNumber) return { confirmed: true, alreadyConfirmed, booking: { status: "BOOKED", consignmentNumber: fresh.consignmentNumber, env: fresh.providerEnv, alreadyBooked: true } };
  if (fresh?.bookingStatus === "UNCERTAIN")
    return { confirmed: true, alreadyConfirmed, booking: { status: "UNKNOWN", message: "A previous booking request had an unclear result, so a consignment may already exist. Check with Century Express and link the number — nothing was re-sent." } };
  if (fresh?.bookingStatus === "REQUESTING")
    return { confirmed: true, alreadyConfirmed, booking: { status: "IN_PROGRESS", message: "A booking request for this order is already in progress. Refresh in a moment — nothing was re-sent." } };
  const blocker = autoBookingBlocker(order);
  if (blocker) return { confirmed: true, alreadyConfirmed, booking: { status: "SKIPPED", message: blocker } };
  if (!courier) return { confirmed: true, alreadyConfirmed, booking: { status: "SKIPPED", message: "Courier details were not provided — book the shipment from the courier section." } };

  try {
    const s = await bookCenturyShipment(orderId, { ...courier, confirmRetry: false }, actor);
    return { confirmed: true, alreadyConfirmed, booking: { status: "BOOKED", consignmentNumber: s.consignmentNumber!, env: s.providerEnv, alreadyBooked: false } };
  } catch (e) {
    // The stored state is the source of truth: UNCERTAIN means "maybe created" — never treat it as a plain failure.
    const after = await prisma.shipment.findUnique({ where: { orderId } });
    const message = e instanceof Error ? e.message : "Courier booking failed";
    if (after?.consignmentNumber) return { confirmed: true, alreadyConfirmed, booking: { status: "BOOKED", consignmentNumber: after.consignmentNumber, env: after.providerEnv, alreadyBooked: true } };
    if (after?.bookingStatus === "UNCERTAIN") return { confirmed: true, alreadyConfirmed, booking: { status: "UNKNOWN", message } };
    if (e instanceof ApiError && e.code === "IN_PROGRESS") return { confirmed: true, alreadyConfirmed, booking: { status: "IN_PROGRESS", message } };
    const fields = e instanceof ApiError && e.fields ? (e.fields as Record<string, string>) : undefined;
    // Rejected before reaching Century (e.g. incomplete address): record it so the courier section shows why.
    if (!after?.bookingStatus) {
      const failure = { provider: CENTURY, bookingStatus: "FAILED" as const, lastError: `Not sent to Century: ${message}${fields ? ` (${Object.values(fields).join("; ")})` : ""}`.slice(0, 500), lastErrorAt: new Date() };
      await prisma.shipment.upsert({ where: { orderId }, create: { orderId, ...failure }, update: failure }).catch(() => {});
    }
    return { confirmed: true, alreadyConfirmed, booking: { status: "FAILED", message, fields } };
  }
}
