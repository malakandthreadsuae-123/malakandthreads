/**
 * Single entry point for the `motion` animation library.
 * Only components that load on demand (drawers, menus, carousels below the fold) use it, so it stays out of
 * the initial JavaScript of every page. Visitors who prefer reduced motion get animations skipped globally.
 */
import { MotionGlobalConfig } from "motion/react";

if (typeof window !== "undefined" && window.matchMedia?.("(prefers-reduced-motion: reduce)").matches) {
  MotionGlobalConfig.skipAnimations = true;
}

export * from "motion/react";
