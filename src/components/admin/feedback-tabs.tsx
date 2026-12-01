import { Tabs } from "./ui";

/** One "Reviews & Feedback" section: website feedback (text + WhatsApp screenshots) and product reviews. */
export function FeedbackTabs({ active, permissions, pendingFeedback, pendingReviews }: { active: "feedback" | "reviews"; permissions: string[]; pendingFeedback?: number; pendingReviews?: number }) {
  const items = [
    permissions.includes("homepage.write") && { href: "/admin/testimonials", label: "Customer feedback", active: active === "feedback", count: pendingFeedback },
    permissions.includes("reviews.write") && { href: "/admin/reviews", label: "Product reviews", active: active === "reviews", count: pendingReviews },
  ].filter(Boolean) as { href: string; label: string; active: boolean; count?: number }[];
  return items.length > 1 ? <Tabs items={items} /> : null;
}
