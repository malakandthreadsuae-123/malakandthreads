"use client";

import dynamic from "next/dynamic";

/**
 * Homepage sections below the first screen, code-split into their own chunks.
 * They are still server-rendered (full HTML for visitors and search engines); only their
 * JavaScript loads and hydrates separately, so the first screen becomes interactive sooner.
 */
export const SeasonIndex = dynamic(() => import("./season-index").then((m) => m.SeasonIndex));
export const ProductTabs = dynamic(() => import("./home-extra").then((m) => m.ProductTabs));
export const VideoStory = dynamic(() => import("./video-story").then((m) => m.VideoStory));
export const CustomerFeedback = dynamic(() => import("./customer-feedback").then((m) => m.CustomerFeedback));
/** Fallback video hero (only used when no brand is set to show in the hero). */
export const Hero = dynamic(() => import("./hero").then((m) => m.Hero));
