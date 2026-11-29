-- Remove the demonstration products (stock photography, isDemo = true). Real products added in Admin are untouched.
-- Variants, images, category links, reviews, wishlists and cart lines cascade; past order lines keep their own
-- name/SKU/price snapshot (their product link becomes NULL).
DELETE FROM `Product` WHERE `isDemo` = true;
