-- Khaadi Khaas: replace the small screenshot crops with HD product photos (WebP).

UPDATE `ProductImage` SET `url` = '/images/products/khaadi-khaas/khaadi-khaas-black-gold-festive-3-piece-suit-5-26-402-f-f1-hd-1.webp', `width` = 400, `height` = 600 WHERE `id` = 'kk_526402ff1_i1';
UPDATE `ProductImage` SET `url` = '/images/products/khaadi-khaas/khaadi-khaas-ivory-festive-3-piece-suit-2-26-215-b-f-a1-hd-1.webp', `width` = 400, `height` = 600 WHERE `id` = 'kk_226215bfa1_i1';
UPDATE `ProductImage` SET `url` = '/images/products/khaadi-khaas/khaadi-khaas-aubergine-festive-2-piece-suit-5-26-402-e-a1-hd-1.webp', `width` = 400, `height` = 600 WHERE `id` = 'kk_526402ea1_i1';
UPDATE `ProductImage` SET `url` = '/images/products/khaadi-khaas/khaadi-khaas-black-white-festive-2-piece-suit-5-26-402-e-j1-hd-1.webp', `width` = 1066, `height` = 1600 WHERE `id` = 'kk_526402ej1_i1';
UPDATE `ProductImage` SET `url` = '/images/products/khaadi-khaas/khaadi-khaas-black-festive-3-piece-suit-5-26-402-f-b1-hd-1.webp', `width` = 1066, `height` = 1600 WHERE `id` = 'kk_526402fb1_i1';
UPDATE `ProductImage` SET `url` = '/images/products/khaadi-khaas/khaadi-khaas-navy-blue-festive-3-piece-suit-5-26-402-f-c1-hd-1.webp', `width` = 400, `height` = 600 WHERE `id` = 'kk_526402fc1_i1';
UPDATE `ProductImage` SET `url` = '/images/products/khaadi-khaas/khaadi-khaas-teal-blue-festive-3-piece-suit-5-26-402-f-d1-hd-1.webp', `width` = 400, `height` = 600 WHERE `id` = 'kk_526402fd1_i1';
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) SELECT 'kk_526402fd1_i2','kk_526402fd1','/images/products/khaadi-khaas/khaadi-khaas-teal-blue-festive-3-piece-suit-5-26-402-f-d1-hd-2.webp',CONCAT(`name`,' — Khaadi Khaas 5-26-402-F-D1 (view 2)'),1066,1600,1 FROM `Product` WHERE `id` = 'kk_526402fd1';

-- 5-26-402-F-D1: show the full-HD close-up first.
UPDATE `ProductImage` SET `sortOrder` = 1 WHERE `id` = 'kk_526402fd1_i1';
UPDATE `ProductImage` SET `sortOrder` = 0 WHERE `id` = 'kk_526402fd1_i2';

-- Khaadi Khaas brand cover: its own photo (it shared the Khaadi Red Tags photo before).
UPDATE `Brand` SET `image` = '/images/products/khaadi-khaas/khaadi-khaas-black-white-festive-2-piece-suit-5-26-402-e-j1-hd-1.webp', `updatedAt` = UTC_TIMESTAMP(3) WHERE `slug` = 'khaadi-khaas';
