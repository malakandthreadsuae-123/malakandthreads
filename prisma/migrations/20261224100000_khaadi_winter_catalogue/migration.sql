-- Khaadi winter catalogue (Ayusha.pdf / khaadi 123.pdf): 81 articles with cropped photos, AED prices and per-size stock.
-- Idempotent (INSERT IGNORE on fixed ids). Stock per size = minimum units across the pieces of the set.

-- 1-26-412-A-A1 · AED 99 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126412aa1','Keyhole Longline Kurta – 1-26-412-A-A1','khaadi-keyhole-longline-kurta-1-26-412-a-a1','KH-1-26-412-A-A1','Khaadi keyhole longline kurta (2-Piece: kurta, pants). Article 1-26-412-A-A1.','Keyhole Longline Kurta by Khaadi.

- Article code: 1-26-412-A-A1
- Pieces: 2-Piece (kurta, pants)
- Fabric: Viscose Twill
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),9900,NULL,9900,'Viscose Twill','ACTIVE',true,false,false,'Keyhole Longline Kurta – 1-26-412-A-A1 | Khaadi UAE','Khaadi Keyhole Longline Kurta (1-26-412-A-A1) for AED 99. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-412-a-a1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126412aa1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126412aa1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126412aa1_i1','kh_126412aa1','/images/products/khaadi/khaadi-keyhole-longline-kurta-1-26-412-a-a1-1.webp','Keyhole Longline Kurta – 1-26-412-A-A1 — Khaadi 1-26-412-A-A1',668,1200,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126412aa1_i2','kh_126412aa1','/images/products/khaadi/khaadi-keyhole-longline-kurta-1-26-412-a-a1-2.webp','Keyhole Longline Kurta – 1-26-412-A-A1 — Khaadi 1-26-412-A-A1 (view 2)',653,1183,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126412aa1_xs','kh_126412aa1','KH-1-26-412-A-A1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126412aa1_xs_init','kh_126412aa1_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126412aa1_s','kh_126412aa1','KH-1-26-412-A-A1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126412aa1_s_init','kh_126412aa1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126412aa1_m','kh_126412aa1','KH-1-26-412-A-A1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126412aa1_m_init','kh_126412aa1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126412aa1_l','kh_126412aa1','KH-1-26-412-A-A1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126412aa1_l_init','kh_126412aa1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126412aa1_xl','kh_126412aa1','KH-1-26-412-A-A1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126412aa1_xl_init','kh_126412aa1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 1-26-412-A-B1 · AED 99 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126412ab1','Longline Tassel Kurta – 1-26-412-A-B1','khaadi-longline-tassel-kurta-1-26-412-a-b1','KH-1-26-412-A-B1','Khaadi longline tassel kurta (2-Piece: kurta, pants). Article 1-26-412-A-B1.','Longline Tassel Kurta by Khaadi.

- Article code: 1-26-412-A-B1
- Pieces: 2-Piece (kurta, pants)
- Fabric: Viscose Twill
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),9900,NULL,9900,'Viscose Twill','ACTIVE',true,false,false,'Longline Tassel Kurta – 1-26-412-A-B1 | Khaadi UAE','Khaadi Longline Tassel Kurta (1-26-412-A-B1) for AED 99. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-412-a-b1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126412ab1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126412ab1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126412ab1_i1','kh_126412ab1','/images/products/khaadi/khaadi-longline-tassel-kurta-1-26-412-a-b1-1.webp','Longline Tassel Kurta – 1-26-412-A-B1 — Khaadi 1-26-412-A-B1',467,1008,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126412ab1_i2','kh_126412ab1','/images/products/khaadi/khaadi-longline-tassel-kurta-1-26-412-a-b1-2.webp','Longline Tassel Kurta – 1-26-412-A-B1 — Khaadi 1-26-412-A-B1 (view 2)',564,1198,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126412ab1_xs','kh_126412ab1','KH-1-26-412-A-B1-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126412ab1_s','kh_126412ab1','KH-1-26-412-A-B1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126412ab1_s_init','kh_126412ab1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126412ab1_m','kh_126412ab1','KH-1-26-412-A-B1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126412ab1_m_init','kh_126412ab1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126412ab1_l','kh_126412ab1','KH-1-26-412-A-B1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126412ab1_l_init','kh_126412ab1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126412ab1_xl','kh_126412ab1','KH-1-26-412-A-B1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126412ab1_xl_init','kh_126412ab1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 1-26-412-A-C1 · AED 99 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126412ac1','Longline V Neck Kurta – 1-26-412-A-C1','khaadi-longline-v-neck-kurta-1-26-412-a-c1','KH-1-26-412-A-C1','Khaadi longline v neck kurta (2-Piece: kurta, pants). Article 1-26-412-A-C1.','Longline V Neck Kurta by Khaadi.

- Article code: 1-26-412-A-C1
- Pieces: 2-Piece (kurta, pants)
- Fabric: Viscose Twill
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),9900,NULL,9900,'Viscose Twill','ACTIVE',true,false,false,'Longline V Neck Kurta – 1-26-412-A-C1 | Khaadi UAE','Khaadi Longline V Neck Kurta (1-26-412-A-C1) for AED 99. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-412-a-c1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126412ac1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126412ac1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126412ac1_i1','kh_126412ac1','/images/products/khaadi/khaadi-longline-v-neck-kurta-1-26-412-a-c1-1.webp','Longline V Neck Kurta – 1-26-412-A-C1 — Khaadi 1-26-412-A-C1',536,1001,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126412ac1_i2','kh_126412ac1','/images/products/khaadi/khaadi-longline-v-neck-kurta-1-26-412-a-c1-2.webp','Longline V Neck Kurta – 1-26-412-A-C1 — Khaadi 1-26-412-A-C1 (view 2)',511,1018,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126412ac1_i3','kh_126412ac1','/images/products/khaadi/khaadi-longline-v-neck-kurta-1-26-412-a-c1-3.webp','Longline V Neck Kurta – 1-26-412-A-C1 — Khaadi 1-26-412-A-C1 (view 3)',500,1009,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126412ac1_xs','kh_126412ac1','KH-1-26-412-A-C1-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126412ac1_s','kh_126412ac1','KH-1-26-412-A-C1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126412ac1_s_init','kh_126412ac1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126412ac1_m','kh_126412ac1','KH-1-26-412-A-C1-M','M',0,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126412ac1_l','kh_126412ac1','KH-1-26-412-A-C1-L','L',0,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126412ac1_xl','kh_126412ac1','KH-1-26-412-A-C1-XL','XL',0,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));

-- 1-26-412-A-D1 · AED 85 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126412ad1','Longline Round Neck Kurta – 1-26-412-A-D1','khaadi-longline-round-neck-kurta-1-26-412-a-d1','KH-1-26-412-A-D1','Khaadi longline round neck kurta (2-Piece: kurta, pants). Article 1-26-412-A-D1.','Longline Round Neck Kurta by Khaadi.

- Article code: 1-26-412-A-D1
- Pieces: 2-Piece (kurta, pants)
- Fabric: Viscose Twill
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),8500,NULL,8500,'Viscose Twill','ACTIVE',true,false,false,'Longline Round Neck Kurta – 1-26-412-A-D1 | Khaadi UAE','Khaadi Longline Round Neck Kurta (1-26-412-A-D1) for AED 85. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-412-a-d1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126412ad1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126412ad1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126412ad1_i1','kh_126412ad1','/images/products/khaadi/khaadi-longline-round-neck-kurta-1-26-412-a-d1-1.webp','Longline Round Neck Kurta – 1-26-412-A-D1 — Khaadi 1-26-412-A-D1',574,1016,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126412ad1_i2','kh_126412ad1','/images/products/khaadi/khaadi-longline-round-neck-kurta-1-26-412-a-d1-2.webp','Longline Round Neck Kurta – 1-26-412-A-D1 — Khaadi 1-26-412-A-D1 (view 2)',536,1013,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126412ad1_i3','kh_126412ad1','/images/products/khaadi/khaadi-longline-round-neck-kurta-1-26-412-a-d1-3.webp','Longline Round Neck Kurta – 1-26-412-A-D1 — Khaadi 1-26-412-A-D1 (view 3)',558,980,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126412ad1_xs','kh_126412ad1','KH-1-26-412-A-D1-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126412ad1_s','kh_126412ad1','KH-1-26-412-A-D1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126412ad1_s_init','kh_126412ad1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126412ad1_m','kh_126412ad1','KH-1-26-412-A-D1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126412ad1_m_init','kh_126412ad1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126412ad1_l','kh_126412ad1','KH-1-26-412-A-D1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126412ad1_l_init','kh_126412ad1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126412ad1_xl','kh_126412ad1','KH-1-26-412-A-D1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126412ad1_xl_init','kh_126412ad1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 1-26-421-A-A2 · AED 79 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126421aa2','Tribal V Neck Kurta – 1-26-421-A-A2','khaadi-tribal-v-neck-kurta-1-26-421-a-a2','KH-1-26-421-A-A2','Khaadi tribal v neck kurta (2-Piece: kurta, pants). Article 1-26-421-A-A2.','Tribal V Neck Kurta by Khaadi.

- Article code: 1-26-421-A-A2
- Pieces: 2-Piece (kurta, pants)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),7900,NULL,7900,'Khaddar','ACTIVE',true,false,false,'Tribal V Neck Kurta – 1-26-421-A-A2 | Khaadi UAE','Khaadi Tribal V Neck Kurta (1-26-421-A-A2) for AED 79. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-421-a-a2',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126421aa2',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126421aa2',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126421aa2_i1','kh_126421aa2','/images/products/khaadi/khaadi-tribal-v-neck-kurta-1-26-421-a-a2-1.webp','Tribal V Neck Kurta – 1-26-421-A-A2 — Khaadi 1-26-421-A-A2',515,1008,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126421aa2_i2','kh_126421aa2','/images/products/khaadi/khaadi-tribal-v-neck-kurta-1-26-421-a-a2-2.webp','Tribal V Neck Kurta – 1-26-421-A-A2 — Khaadi 1-26-421-A-A2 (view 2)',565,999,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126421aa2_i3','kh_126421aa2','/images/products/khaadi/khaadi-tribal-v-neck-kurta-1-26-421-a-a2-3.webp','Tribal V Neck Kurta – 1-26-421-A-A2 — Khaadi 1-26-421-A-A2 (view 3)',505,1001,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421aa2_xs','kh_126421aa2','KH-1-26-421-A-A2-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421aa2_xs_init','kh_126421aa2_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421aa2_s','kh_126421aa2','KH-1-26-421-A-A2-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421aa2_s_init','kh_126421aa2_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421aa2_m','kh_126421aa2','KH-1-26-421-A-A2-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421aa2_m_init','kh_126421aa2_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421aa2_l','kh_126421aa2','KH-1-26-421-A-A2-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421aa2_l_init','kh_126421aa2_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421aa2_xl','kh_126421aa2','KH-1-26-421-A-A2-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421aa2_xl_init','kh_126421aa2_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 1-26-421-A-C2 · AED 85 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126421ac2','Floral V Neck Kurta – 1-26-421-A-C2','khaadi-floral-v-neck-kurta-1-26-421-a-c2','KH-1-26-421-A-C2','Khaadi floral v neck kurta (2-Piece: kurta, pants). Article 1-26-421-A-C2.','Floral V Neck Kurta by Khaadi.

- Article code: 1-26-421-A-C2
- Pieces: 2-Piece (kurta, pants)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),8500,NULL,8500,'Khaddar','ACTIVE',true,false,false,'Floral V Neck Kurta – 1-26-421-A-C2 | Khaadi UAE','Khaadi Floral V Neck Kurta (1-26-421-A-C2) for AED 85. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-421-a-c2',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126421ac2',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126421ac2',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126421ac2_i1','kh_126421ac2','/images/products/khaadi/khaadi-floral-v-neck-kurta-1-26-421-a-c2-1.webp','Floral V Neck Kurta – 1-26-421-A-C2 — Khaadi 1-26-421-A-C2',573,1004,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126421ac2_i2','kh_126421ac2','/images/products/khaadi/khaadi-floral-v-neck-kurta-1-26-421-a-c2-2.webp','Floral V Neck Kurta – 1-26-421-A-C2 — Khaadi 1-26-421-A-C2 (view 2)',551,993,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126421ac2_i3','kh_126421ac2','/images/products/khaadi/khaadi-floral-v-neck-kurta-1-26-421-a-c2-3.webp','Floral V Neck Kurta – 1-26-421-A-C2 — Khaadi 1-26-421-A-C2 (view 3)',523,1001,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421ac2_xs','kh_126421ac2','KH-1-26-421-A-C2-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421ac2_s','kh_126421ac2','KH-1-26-421-A-C2-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421ac2_s_init','kh_126421ac2_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421ac2_m','kh_126421ac2','KH-1-26-421-A-C2-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421ac2_m_init','kh_126421ac2_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421ac2_l','kh_126421ac2','KH-1-26-421-A-C2-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421ac2_l_init','kh_126421ac2_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421ac2_xl','kh_126421ac2','KH-1-26-421-A-C2-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421ac2_xl_init','kh_126421ac2_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 1-26-421-A-D2 · AED 85 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126421ad2','Floral Short Kurta – 1-26-421-A-D2','khaadi-floral-short-kurta-1-26-421-a-d2','KH-1-26-421-A-D2','Khaadi floral short kurta (2-Piece: kurta, pants). Article 1-26-421-A-D2.','Floral Short Kurta by Khaadi.

- Article code: 1-26-421-A-D2
- Pieces: 2-Piece (kurta, pants)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),8500,NULL,8500,'Khaddar','ACTIVE',true,false,false,'Floral Short Kurta – 1-26-421-A-D2 | Khaadi UAE','Khaadi Floral Short Kurta (1-26-421-A-D2) for AED 85. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-421-a-d2',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126421ad2',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126421ad2',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126421ad2_i1','kh_126421ad2','/images/products/khaadi/khaadi-floral-short-kurta-1-26-421-a-d2-1.webp','Floral Short Kurta – 1-26-421-A-D2 — Khaadi 1-26-421-A-D2',557,998,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126421ad2_i2','kh_126421ad2','/images/products/khaadi/khaadi-floral-short-kurta-1-26-421-a-d2-2.webp','Floral Short Kurta – 1-26-421-A-D2 — Khaadi 1-26-421-A-D2 (view 2)',533,1005,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126421ad2_i3','kh_126421ad2','/images/products/khaadi/khaadi-floral-short-kurta-1-26-421-a-d2-3.webp','Floral Short Kurta – 1-26-421-A-D2 — Khaadi 1-26-421-A-D2 (view 3)',546,980,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421ad2_xs','kh_126421ad2','KH-1-26-421-A-D2-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421ad2_s','kh_126421ad2','KH-1-26-421-A-D2-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421ad2_s_init','kh_126421ad2_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421ad2_m','kh_126421ad2','KH-1-26-421-A-D2-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421ad2_m_init','kh_126421ad2_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421ad2_l','kh_126421ad2','KH-1-26-421-A-D2-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421ad2_l_init','kh_126421ad2_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421ad2_xl','kh_126421ad2','KH-1-26-421-A-D2-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421ad2_xl_init','kh_126421ad2_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 1-26-421-A-E1 · AED 79 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126421ae1','Floral V Neck Kurta – 1-26-421-A-E1','khaadi-floral-v-neck-kurta-1-26-421-a-e1','KH-1-26-421-A-E1','Khaadi floral v neck kurta (2-Piece: kurta, pants). Article 1-26-421-A-E1.','Floral V Neck Kurta by Khaadi.

- Article code: 1-26-421-A-E1
- Pieces: 2-Piece (kurta, pants)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),7900,NULL,7900,'Khaddar','ACTIVE',true,false,false,'Floral V Neck Kurta – 1-26-421-A-E1 | Khaadi UAE','Khaadi Floral V Neck Kurta (1-26-421-A-E1) for AED 79. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-421-a-e1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126421ae1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126421ae1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126421ae1_i1','kh_126421ae1','/images/products/khaadi/khaadi-floral-v-neck-kurta-1-26-421-a-e1-1.webp','Floral V Neck Kurta – 1-26-421-A-E1 — Khaadi 1-26-421-A-E1',517,1004,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126421ae1_i2','kh_126421ae1','/images/products/khaadi/khaadi-floral-v-neck-kurta-1-26-421-a-e1-2.webp','Floral V Neck Kurta – 1-26-421-A-E1 — Khaadi 1-26-421-A-E1 (view 2)',486,1019,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126421ae1_i3','kh_126421ae1','/images/products/khaadi/khaadi-floral-v-neck-kurta-1-26-421-a-e1-3.webp','Floral V Neck Kurta – 1-26-421-A-E1 — Khaadi 1-26-421-A-E1 (view 3)',561,1033,2);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126421ae1_i4','kh_126421ae1','/images/products/khaadi/khaadi-floral-v-neck-kurta-1-26-421-a-e1-4.webp','Floral V Neck Kurta – 1-26-421-A-E1 — Khaadi 1-26-421-A-E1 (view 4)',561,1009,3);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421ae1_xs','kh_126421ae1','KH-1-26-421-A-E1-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421ae1_s','kh_126421ae1','KH-1-26-421-A-E1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421ae1_s_init','kh_126421ae1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421ae1_m','kh_126421ae1','KH-1-26-421-A-E1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421ae1_m_init','kh_126421ae1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421ae1_l','kh_126421ae1','KH-1-26-421-A-E1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421ae1_l_init','kh_126421ae1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421ae1_xl','kh_126421ae1','KH-1-26-421-A-E1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421ae1_xl_init','kh_126421ae1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 1-26-421-A-F1 · AED 85 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126421af1','Floral Tassel Kurta – 1-26-421-A-F1','khaadi-floral-tassel-kurta-1-26-421-a-f1','KH-1-26-421-A-F1','Khaadi floral tassel kurta (2-Piece: kurta, pants). Article 1-26-421-A-F1.','Floral Tassel Kurta by Khaadi.

- Article code: 1-26-421-A-F1
- Pieces: 2-Piece (kurta, pants)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),8500,NULL,8500,'Khaddar','ACTIVE',true,false,false,'Floral Tassel Kurta – 1-26-421-A-F1 | Khaadi UAE','Khaadi Floral Tassel Kurta (1-26-421-A-F1) for AED 85. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-421-a-f1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126421af1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126421af1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126421af1_i1','kh_126421af1','/images/products/khaadi/khaadi-floral-tassel-kurta-1-26-421-a-f1-1.webp','Floral Tassel Kurta – 1-26-421-A-F1 — Khaadi 1-26-421-A-F1',545,1021,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126421af1_i2','kh_126421af1','/images/products/khaadi/khaadi-floral-tassel-kurta-1-26-421-a-f1-2.webp','Floral Tassel Kurta – 1-26-421-A-F1 — Khaadi 1-26-421-A-F1 (view 2)',577,985,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421af1_xs','kh_126421af1','KH-1-26-421-A-F1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421af1_xs_init','kh_126421af1_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421af1_s','kh_126421af1','KH-1-26-421-A-F1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421af1_s_init','kh_126421af1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421af1_m','kh_126421af1','KH-1-26-421-A-F1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421af1_m_init','kh_126421af1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421af1_l','kh_126421af1','KH-1-26-421-A-F1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421af1_l_init','kh_126421af1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421af1_xl','kh_126421af1','KH-1-26-421-A-F1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421af1_xl_init','kh_126421af1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 1-26-421-A-G1 · AED 79 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126421ag1','Tribal Tassel Kurta – 1-26-421-A-G1','khaadi-tribal-tassel-kurta-1-26-421-a-g1','KH-1-26-421-A-G1','Khaadi tribal tassel kurta (2-Piece: kurta, pants). Article 1-26-421-A-G1.','Tribal Tassel Kurta by Khaadi.

- Article code: 1-26-421-A-G1
- Pieces: 2-Piece (kurta, pants)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),7900,NULL,7900,'Khaddar','ACTIVE',true,false,false,'Tribal Tassel Kurta – 1-26-421-A-G1 | Khaadi UAE','Khaadi Tribal Tassel Kurta (1-26-421-A-G1) for AED 79. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-421-a-g1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126421ag1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126421ag1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126421ag1_i1','kh_126421ag1','/images/products/khaadi/khaadi-tribal-tassel-kurta-1-26-421-a-g1-1.webp','Tribal Tassel Kurta – 1-26-421-A-G1 — Khaadi 1-26-421-A-G1',573,1002,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126421ag1_i2','kh_126421ag1','/images/products/khaadi/khaadi-tribal-tassel-kurta-1-26-421-a-g1-2.webp','Tribal Tassel Kurta – 1-26-421-A-G1 — Khaadi 1-26-421-A-G1 (view 2)',530,1005,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421ag1_xs','kh_126421ag1','KH-1-26-421-A-G1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421ag1_xs_init','kh_126421ag1_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421ag1_s','kh_126421ag1','KH-1-26-421-A-G1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421ag1_s_init','kh_126421ag1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421ag1_m','kh_126421ag1','KH-1-26-421-A-G1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421ag1_m_init','kh_126421ag1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421ag1_l','kh_126421ag1','KH-1-26-421-A-G1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421ag1_l_init','kh_126421ag1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421ag1_xl','kh_126421ag1','KH-1-26-421-A-G1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421ag1_xl_init','kh_126421ag1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 1-26-421-A-I1 · AED 85 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126421ai1','Floral V Neck Kurta – 1-26-421-A-I1','khaadi-floral-v-neck-kurta-1-26-421-a-i1','KH-1-26-421-A-I1','Khaadi floral v neck kurta (2-Piece: kurta, pants). Article 1-26-421-A-I1.','Floral V Neck Kurta by Khaadi.

- Article code: 1-26-421-A-I1
- Pieces: 2-Piece (kurta, pants)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),8500,NULL,8500,'Khaddar','ACTIVE',true,false,false,'Floral V Neck Kurta – 1-26-421-A-I1 | Khaadi UAE','Khaadi Floral V Neck Kurta (1-26-421-A-I1) for AED 85. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-421-a-i1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126421ai1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126421ai1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126421ai1_i1','kh_126421ai1','/images/products/khaadi/khaadi-floral-v-neck-kurta-1-26-421-a-i1-1.webp','Floral V Neck Kurta – 1-26-421-A-I1 — Khaadi 1-26-421-A-I1',526,1009,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126421ai1_i2','kh_126421ai1','/images/products/khaadi/khaadi-floral-v-neck-kurta-1-26-421-a-i1-2.webp','Floral V Neck Kurta – 1-26-421-A-I1 — Khaadi 1-26-421-A-I1 (view 2)',580,997,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126421ai1_i3','kh_126421ai1','/images/products/khaadi/khaadi-floral-v-neck-kurta-1-26-421-a-i1-3.webp','Floral V Neck Kurta – 1-26-421-A-I1 — Khaadi 1-26-421-A-I1 (view 3)',513,967,2);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126421ai1_i4','kh_126421ai1','/images/products/khaadi/khaadi-floral-v-neck-kurta-1-26-421-a-i1-4.webp','Floral V Neck Kurta – 1-26-421-A-I1 — Khaadi 1-26-421-A-I1 (view 4)',533,991,3);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126421ai1_i5','kh_126421ai1','/images/products/khaadi/khaadi-floral-v-neck-kurta-1-26-421-a-i1-5.webp','Floral V Neck Kurta – 1-26-421-A-I1 — Khaadi 1-26-421-A-I1 (view 5)',483,890,4);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421ai1_xs','kh_126421ai1','KH-1-26-421-A-I1-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421ai1_s','kh_126421ai1','KH-1-26-421-A-I1-S','S',0,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421ai1_m','kh_126421ai1','KH-1-26-421-A-I1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421ai1_m_init','kh_126421ai1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421ai1_l','kh_126421ai1','KH-1-26-421-A-I1-L','L',0,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421ai1_xl','kh_126421ai1','KH-1-26-421-A-I1-XL','XL',0,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));

-- 1-26-421-A-J2 · AED 99 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126421aj2','Floral Paisley Kurta – 1-26-421-A-J2','khaadi-floral-paisley-kurta-1-26-421-a-j2','KH-1-26-421-A-J2','Khaadi floral paisley kurta (2-Piece: kurta, pants). Article 1-26-421-A-J2.','Floral Paisley Kurta by Khaadi.

- Article code: 1-26-421-A-J2
- Pieces: 2-Piece (kurta, pants)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),9900,NULL,9900,'Khaddar','ACTIVE',true,false,false,'Floral Paisley Kurta – 1-26-421-A-J2 | Khaadi UAE','Khaadi Floral Paisley Kurta (1-26-421-A-J2) for AED 99. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-421-a-j2',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126421aj2',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126421aj2',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126421aj2_i1','kh_126421aj2','/images/products/khaadi/khaadi-floral-paisley-kurta-1-26-421-a-j2-1.webp','Floral Paisley Kurta – 1-26-421-A-J2 — Khaadi 1-26-421-A-J2',515,1026,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126421aj2_i2','kh_126421aj2','/images/products/khaadi/khaadi-floral-paisley-kurta-1-26-421-a-j2-2.webp','Floral Paisley Kurta – 1-26-421-A-J2 — Khaadi 1-26-421-A-J2 (view 2)',553,1007,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421aj2_xs','kh_126421aj2','KH-1-26-421-A-J2-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421aj2_s','kh_126421aj2','KH-1-26-421-A-J2-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421aj2_s_init','kh_126421aj2_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421aj2_m','kh_126421aj2','KH-1-26-421-A-J2-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421aj2_m_init','kh_126421aj2_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421aj2_l','kh_126421aj2','KH-1-26-421-A-J2-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421aj2_l_init','kh_126421aj2_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126421aj2_xl','kh_126421aj2','KH-1-26-421-A-J2-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126421aj2_xl_init','kh_126421aj2_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 1-26-441-A-B1 · AED 99 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126441ab1','Floral Button Kurta – 1-26-441-A-B1','khaadi-floral-button-kurta-1-26-441-a-b1','KH-1-26-441-A-B1','Khaadi floral button kurta (2-Piece: kurta, pants). Article 1-26-441-A-B1.','Floral Button Kurta by Khaadi.

- Article code: 1-26-441-A-B1
- Pieces: 2-Piece (kurta, pants)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),9900,NULL,9900,'Khaddar','ACTIVE',true,false,false,'Floral Button Kurta – 1-26-441-A-B1 | Khaadi UAE','Khaadi Floral Button Kurta (1-26-441-A-B1) for AED 99. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-441-a-b1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126441ab1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126441ab1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126441ab1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126441ab1_i1','kh_126441ab1','/images/products/khaadi/khaadi-floral-button-kurta-1-26-441-a-b1-1.webp','Floral Button Kurta – 1-26-441-A-B1 — Khaadi 1-26-441-A-B1',441,1001,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126441ab1_i2','kh_126441ab1','/images/products/khaadi/khaadi-floral-button-kurta-1-26-441-a-b1-2.webp','Floral Button Kurta – 1-26-441-A-B1 — Khaadi 1-26-441-A-B1 (view 2)',553,980,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126441ab1_i3','kh_126441ab1','/images/products/khaadi/khaadi-floral-button-kurta-1-26-441-a-b1-3.webp','Floral Button Kurta – 1-26-441-A-B1 — Khaadi 1-26-441-A-B1 (view 3)',520,1015,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441ab1_xs','kh_126441ab1','KH-1-26-441-A-B1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126441ab1_xs_init','kh_126441ab1_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441ab1_s','kh_126441ab1','KH-1-26-441-A-B1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126441ab1_s_init','kh_126441ab1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441ab1_m','kh_126441ab1','KH-1-26-441-A-B1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126441ab1_m_init','kh_126441ab1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441ab1_l','kh_126441ab1','KH-1-26-441-A-B1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126441ab1_l_init','kh_126441ab1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441ab1_xl','kh_126441ab1','KH-1-26-441-A-B1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126441ab1_xl_init','kh_126441ab1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 1-26-441-A-D1 · AED 99 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126441ad1','Floral V Neck Kurta – 1-26-441-A-D1','khaadi-floral-v-neck-kurta-1-26-441-a-d1','KH-1-26-441-A-D1','Khaadi floral v neck kurta (2-Piece: kurta, pants). Article 1-26-441-A-D1.','Floral V Neck Kurta by Khaadi.

- Article code: 1-26-441-A-D1
- Pieces: 2-Piece (kurta, pants)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),9900,NULL,9900,'Khaddar','ACTIVE',true,false,false,'Floral V Neck Kurta – 1-26-441-A-D1 | Khaadi UAE','Khaadi Floral V Neck Kurta (1-26-441-A-D1) for AED 99. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-441-a-d1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126441ad1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126441ad1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126441ad1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126441ad1_i1','kh_126441ad1','/images/products/khaadi/khaadi-floral-v-neck-kurta-1-26-441-a-d1-1.webp','Floral V Neck Kurta – 1-26-441-A-D1 — Khaadi 1-26-441-A-D1',535,1010,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126441ad1_i2','kh_126441ad1','/images/products/khaadi/khaadi-floral-v-neck-kurta-1-26-441-a-d1-2.webp','Floral V Neck Kurta – 1-26-441-A-D1 — Khaadi 1-26-441-A-D1 (view 2)',545,1026,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126441ad1_i3','kh_126441ad1','/images/products/khaadi/khaadi-floral-v-neck-kurta-1-26-441-a-d1-3.webp','Floral V Neck Kurta – 1-26-441-A-D1 — Khaadi 1-26-441-A-D1 (view 3)',532,985,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441ad1_xs','kh_126441ad1','KH-1-26-441-A-D1-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441ad1_s','kh_126441ad1','KH-1-26-441-A-D1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126441ad1_s_init','kh_126441ad1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441ad1_m','kh_126441ad1','KH-1-26-441-A-D1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126441ad1_m_init','kh_126441ad1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441ad1_l','kh_126441ad1','KH-1-26-441-A-D1-L','L',0,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441ad1_xl','kh_126441ad1','KH-1-26-441-A-D1-XL','XL',0,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));

-- 1-26-441-A-F1 · AED 99 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126441af1','Floral V Neck Kurta – 1-26-441-A-F1','khaadi-floral-v-neck-kurta-1-26-441-a-f1','KH-1-26-441-A-F1','Khaadi floral v neck kurta (2-Piece: kurta, pants). Article 1-26-441-A-F1.','Floral V Neck Kurta by Khaadi.

- Article code: 1-26-441-A-F1
- Pieces: 2-Piece (kurta, pants)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),9900,NULL,9900,'Khaddar','ACTIVE',true,false,false,'Floral V Neck Kurta – 1-26-441-A-F1 | Khaadi UAE','Khaadi Floral V Neck Kurta (1-26-441-A-F1) for AED 99. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-441-a-f1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126441af1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126441af1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126441af1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126441af1_i1','kh_126441af1','/images/products/khaadi/khaadi-floral-v-neck-kurta-1-26-441-a-f1-1.webp','Floral V Neck Kurta – 1-26-441-A-F1 — Khaadi 1-26-441-A-F1',564,971,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126441af1_i2','kh_126441af1','/images/products/khaadi/khaadi-floral-v-neck-kurta-1-26-441-a-f1-2.webp','Floral V Neck Kurta – 1-26-441-A-F1 — Khaadi 1-26-441-A-F1 (view 2)',561,996,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126441af1_i3','kh_126441af1','/images/products/khaadi/khaadi-floral-v-neck-kurta-1-26-441-a-f1-3.webp','Floral V Neck Kurta – 1-26-441-A-F1 — Khaadi 1-26-441-A-F1 (view 3)',514,987,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441af1_xs','kh_126441af1','KH-1-26-441-A-F1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126441af1_xs_init','kh_126441af1_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441af1_s','kh_126441af1','KH-1-26-441-A-F1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126441af1_s_init','kh_126441af1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441af1_m','kh_126441af1','KH-1-26-441-A-F1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126441af1_m_init','kh_126441af1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441af1_l','kh_126441af1','KH-1-26-441-A-F1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126441af1_l_init','kh_126441af1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441af1_xl','kh_126441af1','KH-1-26-441-A-F1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126441af1_xl_init','kh_126441af1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 1-26-441-A-G1 · AED 99 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126441ag1','Floral V Neck Kurta – 1-26-441-A-G1','khaadi-floral-v-neck-kurta-1-26-441-a-g1','KH-1-26-441-A-G1','Khaadi floral v neck kurta (2-Piece: kurta, pants). Article 1-26-441-A-G1.','Floral V Neck Kurta by Khaadi.

- Article code: 1-26-441-A-G1
- Pieces: 2-Piece (kurta, pants)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),9900,NULL,9900,'Khaddar','ACTIVE',true,false,false,'Floral V Neck Kurta – 1-26-441-A-G1 | Khaadi UAE','Khaadi Floral V Neck Kurta (1-26-441-A-G1) for AED 99. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-441-a-g1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126441ag1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126441ag1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126441ag1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126441ag1_i1','kh_126441ag1','/images/products/khaadi/khaadi-floral-v-neck-kurta-1-26-441-a-g1-1.webp','Floral V Neck Kurta – 1-26-441-A-G1 — Khaadi 1-26-441-A-G1',581,1018,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126441ag1_i2','kh_126441ag1','/images/products/khaadi/khaadi-floral-v-neck-kurta-1-26-441-a-g1-2.webp','Floral V Neck Kurta – 1-26-441-A-G1 — Khaadi 1-26-441-A-G1 (view 2)',506,1018,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126441ag1_i3','kh_126441ag1','/images/products/khaadi/khaadi-floral-v-neck-kurta-1-26-441-a-g1-3.webp','Floral V Neck Kurta – 1-26-441-A-G1 — Khaadi 1-26-441-A-G1 (view 3)',537,1005,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441ag1_xs','kh_126441ag1','KH-1-26-441-A-G1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126441ag1_xs_init','kh_126441ag1_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441ag1_s','kh_126441ag1','KH-1-26-441-A-G1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126441ag1_s_init','kh_126441ag1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441ag1_m','kh_126441ag1','KH-1-26-441-A-G1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126441ag1_m_init','kh_126441ag1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441ag1_l','kh_126441ag1','KH-1-26-441-A-G1-L','L',0,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441ag1_xl','kh_126441ag1','KH-1-26-441-A-G1-XL','XL',0,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));

-- 1-26-441-A-H1 · AED 99 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126441ah1','Floral Tassel Kurta – 1-26-441-A-H1','khaadi-floral-tassel-kurta-1-26-441-a-h1','KH-1-26-441-A-H1','Khaadi floral tassel kurta (2-Piece: kurta, pants). Article 1-26-441-A-H1.','Floral Tassel Kurta by Khaadi.

- Article code: 1-26-441-A-H1
- Pieces: 2-Piece (kurta, pants)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),9900,NULL,9900,'Khaddar','ACTIVE',true,false,false,'Floral Tassel Kurta – 1-26-441-A-H1 | Khaadi UAE','Khaadi Floral Tassel Kurta (1-26-441-A-H1) for AED 99. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-441-a-h1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126441ah1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126441ah1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126441ah1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126441ah1_i1','kh_126441ah1','/images/products/khaadi/khaadi-floral-tassel-kurta-1-26-441-a-h1-1.webp','Floral Tassel Kurta – 1-26-441-A-H1 — Khaadi 1-26-441-A-H1',516,1005,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126441ah1_i2','kh_126441ah1','/images/products/khaadi/khaadi-floral-tassel-kurta-1-26-441-a-h1-2.webp','Floral Tassel Kurta – 1-26-441-A-H1 — Khaadi 1-26-441-A-H1 (view 2)',511,969,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126441ah1_i3','kh_126441ah1','/images/products/khaadi/khaadi-floral-tassel-kurta-1-26-441-a-h1-3.webp','Floral Tassel Kurta – 1-26-441-A-H1 — Khaadi 1-26-441-A-H1 (view 3)',518,984,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441ah1_xs','kh_126441ah1','KH-1-26-441-A-H1-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441ah1_s','kh_126441ah1','KH-1-26-441-A-H1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126441ah1_s_init','kh_126441ah1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441ah1_m','kh_126441ah1','KH-1-26-441-A-H1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126441ah1_m_init','kh_126441ah1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441ah1_l','kh_126441ah1','KH-1-26-441-A-H1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126441ah1_l_init','kh_126441ah1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441ah1_xl','kh_126441ah1','KH-1-26-441-A-H1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126441ah1_xl_init','kh_126441ah1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 1-26-441-A-J1 · AED 99 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126441aj1','Floral V Neck Kurta – 1-26-441-A-J1','khaadi-floral-v-neck-kurta-1-26-441-a-j1','KH-1-26-441-A-J1','Khaadi floral v neck kurta (2-Piece: kurta, pants). Article 1-26-441-A-J1.','Floral V Neck Kurta by Khaadi.

- Article code: 1-26-441-A-J1
- Pieces: 2-Piece (kurta, pants)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),9900,NULL,9900,'Khaddar','ACTIVE',true,false,false,'Floral V Neck Kurta – 1-26-441-A-J1 | Khaadi UAE','Khaadi Floral V Neck Kurta (1-26-441-A-J1) for AED 99. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-441-a-j1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126441aj1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126441aj1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126441aj1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126441aj1_i1','kh_126441aj1','/images/products/khaadi/khaadi-floral-v-neck-kurta-1-26-441-a-j1-1.webp','Floral V Neck Kurta – 1-26-441-A-J1 — Khaadi 1-26-441-A-J1',464,1030,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126441aj1_i2','kh_126441aj1','/images/products/khaadi/khaadi-floral-v-neck-kurta-1-26-441-a-j1-2.webp','Floral V Neck Kurta – 1-26-441-A-J1 — Khaadi 1-26-441-A-J1 (view 2)',511,1002,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126441aj1_i3','kh_126441aj1','/images/products/khaadi/khaadi-floral-v-neck-kurta-1-26-441-a-j1-3.webp','Floral V Neck Kurta – 1-26-441-A-J1 — Khaadi 1-26-441-A-J1 (view 3)',551,989,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441aj1_xs','kh_126441aj1','KH-1-26-441-A-J1-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441aj1_s','kh_126441aj1','KH-1-26-441-A-J1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126441aj1_s_init','kh_126441aj1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441aj1_m','kh_126441aj1','KH-1-26-441-A-J1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126441aj1_m_init','kh_126441aj1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441aj1_l','kh_126441aj1','KH-1-26-441-A-J1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126441aj1_l_init','kh_126441aj1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441aj1_xl','kh_126441aj1','KH-1-26-441-A-J1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126441aj1_xl_init','kh_126441aj1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 1-26-441-A-K1 · AED 99 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126441ak1','Floral Longline Kurta – 1-26-441-A-K1','khaadi-floral-longline-kurta-1-26-441-a-k1','KH-1-26-441-A-K1','Khaadi floral longline kurta (2-Piece: kurta, pants). Article 1-26-441-A-K1.','Floral Longline Kurta by Khaadi.

- Article code: 1-26-441-A-K1
- Pieces: 2-Piece (kurta, pants)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),9900,NULL,9900,'Khaddar','ACTIVE',true,false,false,'Floral Longline Kurta – 1-26-441-A-K1 | Khaadi UAE','Khaadi Floral Longline Kurta (1-26-441-A-K1) for AED 99. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-441-a-k1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126441ak1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126441ak1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126441ak1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126441ak1_i1','kh_126441ak1','/images/products/khaadi/khaadi-floral-longline-kurta-1-26-441-a-k1-1.webp','Floral Longline Kurta – 1-26-441-A-K1 — Khaadi 1-26-441-A-K1',538,987,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126441ak1_i2','kh_126441ak1','/images/products/khaadi/khaadi-floral-longline-kurta-1-26-441-a-k1-2.webp','Floral Longline Kurta – 1-26-441-A-K1 — Khaadi 1-26-441-A-K1 (view 2)',555,781,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126441ak1_i3','kh_126441ak1','/images/products/khaadi/khaadi-floral-longline-kurta-1-26-441-a-k1-3.webp','Floral Longline Kurta – 1-26-441-A-K1 — Khaadi 1-26-441-A-K1 (view 3)',540,1003,2);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126441ak1_i4','kh_126441ak1','/images/products/khaadi/khaadi-floral-longline-kurta-1-26-441-a-k1-4.webp','Floral Longline Kurta – 1-26-441-A-K1 — Khaadi 1-26-441-A-K1 (view 4)',576,962,3);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441ak1_xs','kh_126441ak1','KH-1-26-441-A-K1-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441ak1_s','kh_126441ak1','KH-1-26-441-A-K1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126441ak1_s_init','kh_126441ak1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441ak1_m','kh_126441ak1','KH-1-26-441-A-K1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126441ak1_m_init','kh_126441ak1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441ak1_l','kh_126441ak1','KH-1-26-441-A-K1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126441ak1_l_init','kh_126441ak1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441ak1_xl','kh_126441ak1','KH-1-26-441-A-K1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126441ak1_xl_init','kh_126441ak1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 1-26-441-A-L1 · AED 129 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126441al1','Floral V Neck Kurta – 1-26-441-A-L1','khaadi-floral-v-neck-kurta-1-26-441-a-l1','KH-1-26-441-A-L1','Khaadi floral v neck kurta (2-Piece: kurta, pants). Article 1-26-441-A-L1.','Floral V Neck Kurta by Khaadi.

- Article code: 1-26-441-A-L1
- Pieces: 2-Piece (kurta, pants)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),12900,NULL,12900,'Khaddar','ACTIVE',true,false,false,'Floral V Neck Kurta – 1-26-441-A-L1 | Khaadi UAE','Khaadi Floral V Neck Kurta (1-26-441-A-L1) for AED 129. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-441-a-l1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126441al1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126441al1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126441al1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126441al1_i1','kh_126441al1','/images/products/khaadi/khaadi-floral-v-neck-kurta-1-26-441-a-l1-1.webp','Floral V Neck Kurta – 1-26-441-A-L1 — Khaadi 1-26-441-A-L1',507,964,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126441al1_i2','kh_126441al1','/images/products/khaadi/khaadi-floral-v-neck-kurta-1-26-441-a-l1-2.webp','Floral V Neck Kurta – 1-26-441-A-L1 — Khaadi 1-26-441-A-L1 (view 2)',484,1009,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126441al1_i3','kh_126441al1','/images/products/khaadi/khaadi-floral-v-neck-kurta-1-26-441-a-l1-3.webp','Floral V Neck Kurta – 1-26-441-A-L1 — Khaadi 1-26-441-A-L1 (view 3)',531,1026,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441al1_xs','kh_126441al1','KH-1-26-441-A-L1-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441al1_s','kh_126441al1','KH-1-26-441-A-L1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126441al1_s_init','kh_126441al1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441al1_m','kh_126441al1','KH-1-26-441-A-L1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126441al1_m_init','kh_126441al1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441al1_l','kh_126441al1','KH-1-26-441-A-L1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126441al1_l_init','kh_126441al1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126441al1_xl','kh_126441al1','KH-1-26-441-A-L1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126441al1_xl_init','kh_126441al1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 1-26-450-A-A1 · AED 129 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126450aa1','Longline V Neck Kurta – 1-26-450-A-A1','khaadi-longline-v-neck-kurta-1-26-450-a-a1','KH-1-26-450-A-A1','Khaadi longline v neck kurta (2-Piece: kurta, pants). Article 1-26-450-A-A1.','Longline V Neck Kurta by Khaadi.

- Article code: 1-26-450-A-A1
- Pieces: 2-Piece (kurta, pants)
- Fabric: Heavy Textured Cotton
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),12900,NULL,12900,'Heavy Textured Cotton','ACTIVE',true,false,false,'Longline V Neck Kurta – 1-26-450-A-A1 | Khaadi UAE','Khaadi Longline V Neck Kurta (1-26-450-A-A1) for AED 129. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-450-a-a1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126450aa1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126450aa1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126450aa1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126450aa1_i1','kh_126450aa1','/images/products/khaadi/khaadi-longline-v-neck-kurta-1-26-450-a-a1-1.webp','Longline V Neck Kurta – 1-26-450-A-A1 — Khaadi 1-26-450-A-A1',507,1002,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126450aa1_i2','kh_126450aa1','/images/products/khaadi/khaadi-longline-v-neck-kurta-1-26-450-a-a1-2.webp','Longline V Neck Kurta – 1-26-450-A-A1 — Khaadi 1-26-450-A-A1 (view 2)',532,1005,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126450aa1_i3','kh_126450aa1','/images/products/khaadi/khaadi-longline-v-neck-kurta-1-26-450-a-a1-3.webp','Longline V Neck Kurta – 1-26-450-A-A1 — Khaadi 1-26-450-A-A1 (view 3)',535,996,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126450aa1_xs','kh_126450aa1','KH-1-26-450-A-A1-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126450aa1_s','kh_126450aa1','KH-1-26-450-A-A1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126450aa1_s_init','kh_126450aa1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126450aa1_m','kh_126450aa1','KH-1-26-450-A-A1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126450aa1_m_init','kh_126450aa1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126450aa1_l','kh_126450aa1','KH-1-26-450-A-A1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126450aa1_l_init','kh_126450aa1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126450aa1_xl','kh_126450aa1','KH-1-26-450-A-A1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126450aa1_xl_init','kh_126450aa1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 1-26-450-A-C1 · AED 129 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126450ac1','Longline Floral Kurta – 1-26-450-A-C1','khaadi-longline-floral-kurta-1-26-450-a-c1','KH-1-26-450-A-C1','Khaadi longline floral kurta (2-Piece: kurta, pants). Article 1-26-450-A-C1.','Longline Floral Kurta by Khaadi.

- Article code: 1-26-450-A-C1
- Pieces: 2-Piece (kurta, pants)
- Fabric: Heavy Textured Cotton
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),12900,NULL,12900,'Heavy Textured Cotton','ACTIVE',true,false,false,'Longline Floral Kurta – 1-26-450-A-C1 | Khaadi UAE','Khaadi Longline Floral Kurta (1-26-450-A-C1) for AED 129. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-450-a-c1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126450ac1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126450ac1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126450ac1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126450ac1_i1','kh_126450ac1','/images/products/khaadi/khaadi-longline-floral-kurta-1-26-450-a-c1-1.webp','Longline Floral Kurta – 1-26-450-A-C1 — Khaadi 1-26-450-A-C1',534,1016,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126450ac1_i2','kh_126450ac1','/images/products/khaadi/khaadi-longline-floral-kurta-1-26-450-a-c1-2.webp','Longline Floral Kurta – 1-26-450-A-C1 — Khaadi 1-26-450-A-C1 (view 2)',463,1014,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126450ac1_i3','kh_126450ac1','/images/products/khaadi/khaadi-longline-floral-kurta-1-26-450-a-c1-3.webp','Longline Floral Kurta – 1-26-450-A-C1 — Khaadi 1-26-450-A-C1 (view 3)',565,1023,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126450ac1_xs','kh_126450ac1','KH-1-26-450-A-C1-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126450ac1_s','kh_126450ac1','KH-1-26-450-A-C1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126450ac1_s_init','kh_126450ac1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126450ac1_m','kh_126450ac1','KH-1-26-450-A-C1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126450ac1_m_init','kh_126450ac1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126450ac1_l','kh_126450ac1','KH-1-26-450-A-C1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126450ac1_l_init','kh_126450ac1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126450ac1_xl','kh_126450ac1','KH-1-26-450-A-C1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126450ac1_xl_init','kh_126450ac1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 1-26-450-A-D1 · AED 129 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126450ad1','Floral Longline Kurta – 1-26-450-A-D1','khaadi-floral-longline-kurta-1-26-450-a-d1','KH-1-26-450-A-D1','Khaadi floral longline kurta (2-Piece: kurta, pants). Article 1-26-450-A-D1.','Floral Longline Kurta by Khaadi.

- Article code: 1-26-450-A-D1
- Pieces: 2-Piece (kurta, pants)
- Fabric: Heavy Textured Cotton
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),12900,NULL,12900,'Heavy Textured Cotton','ACTIVE',true,false,false,'Floral Longline Kurta – 1-26-450-A-D1 | Khaadi UAE','Khaadi Floral Longline Kurta (1-26-450-A-D1) for AED 129. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-450-a-d1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126450ad1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126450ad1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126450ad1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126450ad1_i1','kh_126450ad1','/images/products/khaadi/khaadi-floral-longline-kurta-1-26-450-a-d1-1.webp','Floral Longline Kurta – 1-26-450-A-D1 — Khaadi 1-26-450-A-D1',499,1009,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126450ad1_i2','kh_126450ad1','/images/products/khaadi/khaadi-floral-longline-kurta-1-26-450-a-d1-2.webp','Floral Longline Kurta – 1-26-450-A-D1 — Khaadi 1-26-450-A-D1 (view 2)',511,1028,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126450ad1_i3','kh_126450ad1','/images/products/khaadi/khaadi-floral-longline-kurta-1-26-450-a-d1-3.webp','Floral Longline Kurta – 1-26-450-A-D1 — Khaadi 1-26-450-A-D1 (view 3)',497,1030,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126450ad1_xs','kh_126450ad1','KH-1-26-450-A-D1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126450ad1_xs_init','kh_126450ad1_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126450ad1_s','kh_126450ad1','KH-1-26-450-A-D1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126450ad1_s_init','kh_126450ad1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126450ad1_m','kh_126450ad1','KH-1-26-450-A-D1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126450ad1_m_init','kh_126450ad1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126450ad1_l','kh_126450ad1','KH-1-26-450-A-D1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126450ad1_l_init','kh_126450ad1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126450ad1_xl','kh_126450ad1','KH-1-26-450-A-D1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126450ad1_xl_init','kh_126450ad1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 1-26-450-A-F1 · AED 129 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126450af1','Longline V Neck Kurta – 1-26-450-A-F1','khaadi-longline-v-neck-kurta-1-26-450-a-f1','KH-1-26-450-A-F1','Khaadi longline v neck kurta (2-Piece: kurta, pants). Article 1-26-450-A-F1.','Longline V Neck Kurta by Khaadi.

- Article code: 1-26-450-A-F1
- Pieces: 2-Piece (kurta, pants)
- Fabric: Heavy Textured Cotton
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),12900,NULL,12900,'Heavy Textured Cotton','ACTIVE',true,false,false,'Longline V Neck Kurta – 1-26-450-A-F1 | Khaadi UAE','Khaadi Longline V Neck Kurta (1-26-450-A-F1) for AED 129. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-450-a-f1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126450af1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126450af1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126450af1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126450af1_i1','kh_126450af1','/images/products/khaadi/khaadi-longline-v-neck-kurta-1-26-450-a-f1-1.webp','Longline V Neck Kurta – 1-26-450-A-F1 — Khaadi 1-26-450-A-F1',557,997,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126450af1_i2','kh_126450af1','/images/products/khaadi/khaadi-longline-v-neck-kurta-1-26-450-a-f1-2.webp','Longline V Neck Kurta – 1-26-450-A-F1 — Khaadi 1-26-450-A-F1 (view 2)',549,1016,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126450af1_xs','kh_126450af1','KH-1-26-450-A-F1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126450af1_xs_init','kh_126450af1_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126450af1_s','kh_126450af1','KH-1-26-450-A-F1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126450af1_s_init','kh_126450af1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126450af1_m','kh_126450af1','KH-1-26-450-A-F1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126450af1_m_init','kh_126450af1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126450af1_l','kh_126450af1','KH-1-26-450-A-F1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126450af1_l_init','kh_126450af1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126450af1_xl','kh_126450af1','KH-1-26-450-A-F1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126450af1_xl_init','kh_126450af1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 1-26-450-A-G2 · AED 99 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126450ag2','Longline V Neck Kurta – 1-26-450-A-G2','khaadi-longline-v-neck-kurta-1-26-450-a-g2','KH-1-26-450-A-G2','Khaadi longline v neck kurta (2-Piece: kurta, pants). Article 1-26-450-A-G2.','Longline V Neck Kurta by Khaadi.

- Article code: 1-26-450-A-G2
- Pieces: 2-Piece (kurta, pants)
- Fabric: Heavy Textured Cotton
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),9900,NULL,9900,'Heavy Textured Cotton','ACTIVE',true,false,false,'Longline V Neck Kurta – 1-26-450-A-G2 | Khaadi UAE','Khaadi Longline V Neck Kurta (1-26-450-A-G2) for AED 99. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-450-a-g2',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126450ag2',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126450ag2',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126450ag2',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126450ag2_i1','kh_126450ag2','/images/products/khaadi/khaadi-longline-v-neck-kurta-1-26-450-a-g2-1.webp','Longline V Neck Kurta – 1-26-450-A-G2 — Khaadi 1-26-450-A-G2',480,995,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126450ag2_i2','kh_126450ag2','/images/products/khaadi/khaadi-longline-v-neck-kurta-1-26-450-a-g2-2.webp','Longline V Neck Kurta – 1-26-450-A-G2 — Khaadi 1-26-450-A-G2 (view 2)',554,998,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126450ag2_i3','kh_126450ag2','/images/products/khaadi/khaadi-longline-v-neck-kurta-1-26-450-a-g2-3.webp','Longline V Neck Kurta – 1-26-450-A-G2 — Khaadi 1-26-450-A-G2 (view 3)',566,995,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126450ag2_xs','kh_126450ag2','KH-1-26-450-A-G2-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126450ag2_xs_init','kh_126450ag2_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126450ag2_s','kh_126450ag2','KH-1-26-450-A-G2-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126450ag2_s_init','kh_126450ag2_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126450ag2_m','kh_126450ag2','KH-1-26-450-A-G2-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126450ag2_m_init','kh_126450ag2_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126450ag2_l','kh_126450ag2','KH-1-26-450-A-G2-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126450ag2_l_init','kh_126450ag2_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126450ag2_xl','kh_126450ag2','KH-1-26-450-A-G2-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126450ag2_xl_init','kh_126450ag2_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 1-26-450-A-J1 · AED 89 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126450aj1','Short Floral Kurta – 1-26-450-A-J1','khaadi-short-floral-kurta-1-26-450-a-j1','KH-1-26-450-A-J1','Khaadi short floral kurta (2-Piece: kurta, pants). Article 1-26-450-A-J1.','Short Floral Kurta by Khaadi.

- Article code: 1-26-450-A-J1
- Pieces: 2-Piece (kurta, pants)
- Fabric: Heavy Textured Cotton
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),8900,NULL,8900,'Heavy Textured Cotton','ACTIVE',true,false,false,'Short Floral Kurta – 1-26-450-A-J1 | Khaadi UAE','Khaadi Short Floral Kurta (1-26-450-A-J1) for AED 89. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-450-a-j1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126450aj1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126450aj1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126450aj1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126450aj1_i1','kh_126450aj1','/images/products/khaadi/khaadi-short-floral-kurta-1-26-450-a-j1-1.webp','Short Floral Kurta – 1-26-450-A-J1 — Khaadi 1-26-450-A-J1',507,1016,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126450aj1_i2','kh_126450aj1','/images/products/khaadi/khaadi-short-floral-kurta-1-26-450-a-j1-2.webp','Short Floral Kurta – 1-26-450-A-J1 — Khaadi 1-26-450-A-J1 (view 2)',495,1010,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126450aj1_i3','kh_126450aj1','/images/products/khaadi/khaadi-short-floral-kurta-1-26-450-a-j1-3.webp','Short Floral Kurta – 1-26-450-A-J1 — Khaadi 1-26-450-A-J1 (view 3)',565,1016,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126450aj1_xs','kh_126450aj1','KH-1-26-450-A-J1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126450aj1_xs_init','kh_126450aj1_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126450aj1_s','kh_126450aj1','KH-1-26-450-A-J1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126450aj1_s_init','kh_126450aj1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126450aj1_m','kh_126450aj1','KH-1-26-450-A-J1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126450aj1_m_init','kh_126450aj1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126450aj1_l','kh_126450aj1','KH-1-26-450-A-J1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126450aj1_l_init','kh_126450aj1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126450aj1_xl','kh_126450aj1','KH-1-26-450-A-J1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126450aj1_xl_init','kh_126450aj1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 1-26-501-A-A1 · AED 89 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126501aa1','Pleated V Neck Kurta – 1-26-501-A-A1','khaadi-pleated-v-neck-kurta-1-26-501-a-a1','KH-1-26-501-A-A1','Khaadi pleated v neck kurta (2-Piece: kurta, pants). Article 1-26-501-A-A1.','Pleated V Neck Kurta by Khaadi.

- Article code: 1-26-501-A-A1
- Pieces: 2-Piece (kurta, pants)
- Fabric: Textured Cotton
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),8900,NULL,8900,'Textured Cotton','ACTIVE',true,false,false,'Pleated V Neck Kurta – 1-26-501-A-A1 | Khaadi UAE','Khaadi Pleated V Neck Kurta (1-26-501-A-A1) for AED 89. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-501-a-a1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126501aa1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126501aa1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126501aa1_i1','kh_126501aa1','/images/products/khaadi/khaadi-pleated-v-neck-kurta-1-26-501-a-a1-1.webp','Pleated V Neck Kurta – 1-26-501-A-A1 — Khaadi 1-26-501-A-A1',526,937,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126501aa1_i2','kh_126501aa1','/images/products/khaadi/khaadi-pleated-v-neck-kurta-1-26-501-a-a1-2.webp','Pleated V Neck Kurta – 1-26-501-A-A1 — Khaadi 1-26-501-A-A1 (view 2)',553,941,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126501aa1_xs','kh_126501aa1','KH-1-26-501-A-A1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126501aa1_xs_init','kh_126501aa1_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126501aa1_s','kh_126501aa1','KH-1-26-501-A-A1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126501aa1_s_init','kh_126501aa1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126501aa1_m','kh_126501aa1','KH-1-26-501-A-A1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126501aa1_m_init','kh_126501aa1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126501aa1_l','kh_126501aa1','KH-1-26-501-A-A1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126501aa1_l_init','kh_126501aa1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126501aa1_xl','kh_126501aa1','KH-1-26-501-A-A1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126501aa1_xl_init','kh_126501aa1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 1-26-501-A-B1 · AED 89 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126501ab1','Longline Round Neck Kurta – 1-26-501-A-B1','khaadi-longline-round-neck-kurta-1-26-501-a-b1','KH-1-26-501-A-B1','Khaadi longline round neck kurta (2-Piece: kurta, pants). Article 1-26-501-A-B1.','Longline Round Neck Kurta by Khaadi.

- Article code: 1-26-501-A-B1
- Pieces: 2-Piece (kurta, pants)
- Fabric: Textured Cotton
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),8900,NULL,8900,'Textured Cotton','ACTIVE',true,false,false,'Longline Round Neck Kurta – 1-26-501-A-B1 | Khaadi UAE','Khaadi Longline Round Neck Kurta (1-26-501-A-B1) for AED 89. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-501-a-b1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126501ab1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126501ab1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126501ab1_i1','kh_126501ab1','/images/products/khaadi/khaadi-longline-round-neck-kurta-1-26-501-a-b1-1.webp','Longline Round Neck Kurta – 1-26-501-A-B1 — Khaadi 1-26-501-A-B1',526,987,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126501ab1_i2','kh_126501ab1','/images/products/khaadi/khaadi-longline-round-neck-kurta-1-26-501-a-b1-2.webp','Longline Round Neck Kurta – 1-26-501-A-B1 — Khaadi 1-26-501-A-B1 (view 2)',539,1021,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126501ab1_i3','kh_126501ab1','/images/products/khaadi/khaadi-longline-round-neck-kurta-1-26-501-a-b1-3.webp','Longline Round Neck Kurta – 1-26-501-A-B1 — Khaadi 1-26-501-A-B1 (view 3)',546,989,2);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126501ab1_i4','kh_126501ab1','/images/products/khaadi/khaadi-longline-round-neck-kurta-1-26-501-a-b1-4.webp','Longline Round Neck Kurta – 1-26-501-A-B1 — Khaadi 1-26-501-A-B1 (view 4)',491,987,3);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126501ab1_xs','kh_126501ab1','KH-1-26-501-A-B1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126501ab1_xs_init','kh_126501ab1_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126501ab1_s','kh_126501ab1','KH-1-26-501-A-B1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126501ab1_s_init','kh_126501ab1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126501ab1_m','kh_126501ab1','KH-1-26-501-A-B1-M','M',0,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126501ab1_l','kh_126501ab1','KH-1-26-501-A-B1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126501ab1_l_init','kh_126501ab1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126501ab1_xl','kh_126501ab1','KH-1-26-501-A-B1-XL','XL',0,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));

-- 1-26-501-A-C1 · AED 89 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126501ac1','Short V Neck Kurta – 1-26-501-A-C1','khaadi-short-v-neck-kurta-1-26-501-a-c1','KH-1-26-501-A-C1','Khaadi short v neck kurta (2-Piece: kurta, pants). Article 1-26-501-A-C1.','Short V Neck Kurta by Khaadi.

- Article code: 1-26-501-A-C1
- Pieces: 2-Piece (kurta, pants)
- Fabric: Textured Cotton
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),8900,NULL,8900,'Textured Cotton','ACTIVE',true,false,false,'Short V Neck Kurta – 1-26-501-A-C1 | Khaadi UAE','Khaadi Short V Neck Kurta (1-26-501-A-C1) for AED 89. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-501-a-c1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126501ac1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126501ac1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126501ac1_i1','kh_126501ac1','/images/products/khaadi/khaadi-short-v-neck-kurta-1-26-501-a-c1-1.webp','Short V Neck Kurta – 1-26-501-A-C1 — Khaadi 1-26-501-A-C1',507,992,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126501ac1_i2','kh_126501ac1','/images/products/khaadi/khaadi-short-v-neck-kurta-1-26-501-a-c1-2.webp','Short V Neck Kurta – 1-26-501-A-C1 — Khaadi 1-26-501-A-C1 (view 2)',534,990,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126501ac1_i3','kh_126501ac1','/images/products/khaadi/khaadi-short-v-neck-kurta-1-26-501-a-c1-3.webp','Short V Neck Kurta – 1-26-501-A-C1 — Khaadi 1-26-501-A-C1 (view 3)',474,997,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126501ac1_xs','kh_126501ac1','KH-1-26-501-A-C1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126501ac1_xs_init','kh_126501ac1_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126501ac1_s','kh_126501ac1','KH-1-26-501-A-C1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126501ac1_s_init','kh_126501ac1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126501ac1_m','kh_126501ac1','KH-1-26-501-A-C1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126501ac1_m_init','kh_126501ac1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126501ac1_l','kh_126501ac1','KH-1-26-501-A-C1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126501ac1_l_init','kh_126501ac1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126501ac1_xl','kh_126501ac1','KH-1-26-501-A-C1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126501ac1_xl_init','kh_126501ac1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 1-26-501-A-D1 · AED 89 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126501ad1','Longline V Neck Kurta – 1-26-501-A-D1','khaadi-longline-v-neck-kurta-1-26-501-a-d1','KH-1-26-501-A-D1','Khaadi longline v neck kurta (2-Piece: kurta, pants). Article 1-26-501-A-D1.','Longline V Neck Kurta by Khaadi.

- Article code: 1-26-501-A-D1
- Pieces: 2-Piece (kurta, pants)
- Fabric: Textured Cotton
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),8900,NULL,8900,'Textured Cotton','ACTIVE',true,false,false,'Longline V Neck Kurta – 1-26-501-A-D1 | Khaadi UAE','Khaadi Longline V Neck Kurta (1-26-501-A-D1) for AED 89. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-501-a-d1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126501ad1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126501ad1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126501ad1_i1','kh_126501ad1','/images/products/khaadi/khaadi-longline-v-neck-kurta-1-26-501-a-d1-1.webp','Longline V Neck Kurta – 1-26-501-A-D1 — Khaadi 1-26-501-A-D1',543,1005,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126501ad1_i2','kh_126501ad1','/images/products/khaadi/khaadi-longline-v-neck-kurta-1-26-501-a-d1-2.webp','Longline V Neck Kurta – 1-26-501-A-D1 — Khaadi 1-26-501-A-D1 (view 2)',513,1026,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126501ad1_i3','kh_126501ad1','/images/products/khaadi/khaadi-longline-v-neck-kurta-1-26-501-a-d1-3.webp','Longline V Neck Kurta – 1-26-501-A-D1 — Khaadi 1-26-501-A-D1 (view 3)',420,1021,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126501ad1_xs','kh_126501ad1','KH-1-26-501-A-D1-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126501ad1_s','kh_126501ad1','KH-1-26-501-A-D1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126501ad1_s_init','kh_126501ad1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126501ad1_m','kh_126501ad1','KH-1-26-501-A-D1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126501ad1_m_init','kh_126501ad1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126501ad1_l','kh_126501ad1','KH-1-26-501-A-D1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126501ad1_l_init','kh_126501ad1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126501ad1_xl','kh_126501ad1','KH-1-26-501-A-D1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126501ad1_xl_init','kh_126501ad1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 1-26-501-A-E1 · AED 109 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126501ae1','Knotted V Neck Kurta – 1-26-501-A-E1','khaadi-knotted-v-neck-kurta-1-26-501-a-e1','KH-1-26-501-A-E1','Khaadi knotted v neck kurta (2-Piece: kurta, pants). Article 1-26-501-A-E1.','Knotted V Neck Kurta by Khaadi.

- Article code: 1-26-501-A-E1
- Pieces: 2-Piece (kurta, pants)
- Fabric: Textured Cotton
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),10900,NULL,10900,'Textured Cotton','ACTIVE',true,false,false,'Knotted V Neck Kurta – 1-26-501-A-E1 | Khaadi UAE','Khaadi Knotted V Neck Kurta (1-26-501-A-E1) for AED 109. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-501-a-e1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126501ae1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126501ae1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126501ae1_i1','kh_126501ae1','/images/products/khaadi/khaadi-knotted-v-neck-kurta-1-26-501-a-e1-1.webp','Knotted V Neck Kurta – 1-26-501-A-E1 — Khaadi 1-26-501-A-E1',535,976,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126501ae1_i2','kh_126501ae1','/images/products/khaadi/khaadi-knotted-v-neck-kurta-1-26-501-a-e1-2.webp','Knotted V Neck Kurta – 1-26-501-A-E1 — Khaadi 1-26-501-A-E1 (view 2)',450,997,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126501ae1_xs','kh_126501ae1','KH-1-26-501-A-E1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126501ae1_xs_init','kh_126501ae1_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126501ae1_s','kh_126501ae1','KH-1-26-501-A-E1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126501ae1_s_init','kh_126501ae1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126501ae1_m','kh_126501ae1','KH-1-26-501-A-E1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126501ae1_m_init','kh_126501ae1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126501ae1_l','kh_126501ae1','KH-1-26-501-A-E1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126501ae1_l_init','kh_126501ae1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126501ae1_xl','kh_126501ae1','KH-1-26-501-A-E1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126501ae1_xl_init','kh_126501ae1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 6-26-409-A-A2 · AED 109 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_626409aa2','Geometric V Neck Kurta – 6-26-409-A-A2','khaadi-geometric-v-neck-kurta-6-26-409-a-a2','KH-6-26-409-A-A2','Khaadi geometric v neck kurta (2-Piece: kurta, pants). Article 6-26-409-A-A2.','Geometric V Neck Kurta by Khaadi.

- Article code: 6-26-409-A-A2
- Pieces: 2-Piece (kurta, pants)
- Fabric: Viscose Crepe
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),10900,NULL,10900,'Viscose Crepe','ACTIVE',true,false,false,'Geometric V Neck Kurta – 6-26-409-A-A2 | Khaadi UAE','Khaadi Geometric V Neck Kurta (6-26-409-A-A2) for AED 109. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 6-26-409-a-a2',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_626409aa2',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_626409aa2',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_626409aa2_i1','kh_626409aa2','/images/products/khaadi/khaadi-geometric-v-neck-kurta-6-26-409-a-a2-1.webp','Geometric V Neck Kurta – 6-26-409-A-A2 — Khaadi 6-26-409-A-A2',499,1009,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_626409aa2_i2','kh_626409aa2','/images/products/khaadi/khaadi-geometric-v-neck-kurta-6-26-409-a-a2-2.webp','Geometric V Neck Kurta – 6-26-409-A-A2 — Khaadi 6-26-409-A-A2 (view 2)',478,994,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_626409aa2_i3','kh_626409aa2','/images/products/khaadi/khaadi-geometric-v-neck-kurta-6-26-409-a-a2-3.webp','Geometric V Neck Kurta – 6-26-409-A-A2 — Khaadi 6-26-409-A-A2 (view 3)',470,1010,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409aa2_xs','kh_626409aa2','KH-6-26-409-A-A2-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409aa2_xs_init','kh_626409aa2_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409aa2_s','kh_626409aa2','KH-6-26-409-A-A2-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409aa2_s_init','kh_626409aa2_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409aa2_m','kh_626409aa2','KH-6-26-409-A-A2-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409aa2_m_init','kh_626409aa2_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409aa2_l','kh_626409aa2','KH-6-26-409-A-A2-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409aa2_l_init','kh_626409aa2_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409aa2_xl','kh_626409aa2','KH-6-26-409-A-A2-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409aa2_xl_init','kh_626409aa2_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 6-26-409-A-B1 · AED 109 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_626409ab1','Floral Geometric Kurta – 6-26-409-A-B1','khaadi-floral-geometric-kurta-6-26-409-a-b1','KH-6-26-409-A-B1','Khaadi floral geometric kurta (2-Piece: kurta, pants). Article 6-26-409-A-B1.','Floral Geometric Kurta by Khaadi.

- Article code: 6-26-409-A-B1
- Pieces: 2-Piece (kurta, pants)
- Fabric: Viscose Crepe
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),10900,NULL,10900,'Viscose Crepe','ACTIVE',true,false,false,'Floral Geometric Kurta – 6-26-409-A-B1 | Khaadi UAE','Khaadi Floral Geometric Kurta (6-26-409-A-B1) for AED 109. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 6-26-409-a-b1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_626409ab1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_626409ab1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_626409ab1_i1','kh_626409ab1','/images/products/khaadi/khaadi-floral-geometric-kurta-6-26-409-a-b1-1.webp','Floral Geometric Kurta – 6-26-409-A-B1 — Khaadi 6-26-409-A-B1',503,1003,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_626409ab1_i2','kh_626409ab1','/images/products/khaadi/khaadi-floral-geometric-kurta-6-26-409-a-b1-2.webp','Floral Geometric Kurta – 6-26-409-A-B1 — Khaadi 6-26-409-A-B1 (view 2)',515,1007,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_626409ab1_i3','kh_626409ab1','/images/products/khaadi/khaadi-floral-geometric-kurta-6-26-409-a-b1-3.webp','Floral Geometric Kurta – 6-26-409-A-B1 — Khaadi 6-26-409-A-B1 (view 3)',516,989,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409ab1_xs','kh_626409ab1','KH-6-26-409-A-B1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409ab1_xs_init','kh_626409ab1_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409ab1_s','kh_626409ab1','KH-6-26-409-A-B1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409ab1_s_init','kh_626409ab1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409ab1_m','kh_626409ab1','KH-6-26-409-A-B1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409ab1_m_init','kh_626409ab1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409ab1_l','kh_626409ab1','KH-6-26-409-A-B1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409ab1_l_init','kh_626409ab1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409ab1_xl','kh_626409ab1','KH-6-26-409-A-B1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409ab1_xl_init','kh_626409ab1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 6-26-409-A-D1 · AED 109 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_626409ad1','Floral Paisley Kurta – 6-26-409-A-D1','khaadi-floral-paisley-kurta-6-26-409-a-d1','KH-6-26-409-A-D1','Khaadi floral paisley kurta (2-Piece: kurta, pants). Article 6-26-409-A-D1.','Floral Paisley Kurta by Khaadi.

- Article code: 6-26-409-A-D1
- Pieces: 2-Piece (kurta, pants)
- Fabric: Viscose Crepe
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),10900,NULL,10900,'Viscose Crepe','ACTIVE',true,false,false,'Floral Paisley Kurta – 6-26-409-A-D1 | Khaadi UAE','Khaadi Floral Paisley Kurta (6-26-409-A-D1) for AED 109. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 6-26-409-a-d1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_626409ad1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_626409ad1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_626409ad1_i1','kh_626409ad1','/images/products/khaadi/khaadi-floral-paisley-kurta-6-26-409-a-d1-1.webp','Floral Paisley Kurta – 6-26-409-A-D1 — Khaadi 6-26-409-A-D1',463,1013,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_626409ad1_i2','kh_626409ad1','/images/products/khaadi/khaadi-floral-paisley-kurta-6-26-409-a-d1-2.webp','Floral Paisley Kurta – 6-26-409-A-D1 — Khaadi 6-26-409-A-D1 (view 2)',538,1044,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_626409ad1_i3','kh_626409ad1','/images/products/khaadi/khaadi-floral-paisley-kurta-6-26-409-a-d1-3.webp','Floral Paisley Kurta – 6-26-409-A-D1 — Khaadi 6-26-409-A-D1 (view 3)',557,1013,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409ad1_xs','kh_626409ad1','KH-6-26-409-A-D1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409ad1_xs_init','kh_626409ad1_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409ad1_s','kh_626409ad1','KH-6-26-409-A-D1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409ad1_s_init','kh_626409ad1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409ad1_m','kh_626409ad1','KH-6-26-409-A-D1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409ad1_m_init','kh_626409ad1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409ad1_l','kh_626409ad1','KH-6-26-409-A-D1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409ad1_l_init','kh_626409ad1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409ad1_xl','kh_626409ad1','KH-6-26-409-A-D1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409ad1_xl_init','kh_626409ad1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 6-26-409-A-E1 · AED 119 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_626409ae1','Floral Paisley Kurta – 6-26-409-A-E1','khaadi-floral-paisley-kurta-6-26-409-a-e1','KH-6-26-409-A-E1','Khaadi floral paisley kurta (2-Piece: kurta, pants). Article 6-26-409-A-E1.','Floral Paisley Kurta by Khaadi.

- Article code: 6-26-409-A-E1
- Pieces: 2-Piece (kurta, pants)
- Fabric: Viscose Crepe
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),11900,NULL,11900,'Viscose Crepe','ACTIVE',true,false,false,'Floral Paisley Kurta – 6-26-409-A-E1 | Khaadi UAE','Khaadi Floral Paisley Kurta (6-26-409-A-E1) for AED 119. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 6-26-409-a-e1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_626409ae1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_626409ae1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_626409ae1_i1','kh_626409ae1','/images/products/khaadi/khaadi-floral-paisley-kurta-6-26-409-a-e1-1.webp','Floral Paisley Kurta – 6-26-409-A-E1 — Khaadi 6-26-409-A-E1',508,997,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_626409ae1_i2','kh_626409ae1','/images/products/khaadi/khaadi-floral-paisley-kurta-6-26-409-a-e1-2.webp','Floral Paisley Kurta – 6-26-409-A-E1 — Khaadi 6-26-409-A-E1 (view 2)',538,956,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_626409ae1_i3','kh_626409ae1','/images/products/khaadi/khaadi-floral-paisley-kurta-6-26-409-a-e1-3.webp','Floral Paisley Kurta – 6-26-409-A-E1 — Khaadi 6-26-409-A-E1 (view 3)',440,991,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409ae1_xs','kh_626409ae1','KH-6-26-409-A-E1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409ae1_xs_init','kh_626409ae1_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409ae1_s','kh_626409ae1','KH-6-26-409-A-E1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409ae1_s_init','kh_626409ae1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409ae1_m','kh_626409ae1','KH-6-26-409-A-E1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409ae1_m_init','kh_626409ae1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409ae1_l','kh_626409ae1','KH-6-26-409-A-E1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409ae1_l_init','kh_626409ae1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409ae1_xl','kh_626409ae1','KH-6-26-409-A-E1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409ae1_xl_init','kh_626409ae1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 6-26-409-A-F2 · AED 109 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_626409af2','Longline Button Kurta – 6-26-409-A-F2','khaadi-longline-button-kurta-6-26-409-a-f2','KH-6-26-409-A-F2','Khaadi longline button kurta (2-Piece: kurta, pants). Article 6-26-409-A-F2.','Longline Button Kurta by Khaadi.

- Article code: 6-26-409-A-F2
- Pieces: 2-Piece (kurta, pants)
- Fabric: Viscose Crepe
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),10900,NULL,10900,'Viscose Crepe','ACTIVE',true,false,false,'Longline Button Kurta – 6-26-409-A-F2 | Khaadi UAE','Khaadi Longline Button Kurta (6-26-409-A-F2) for AED 109. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 6-26-409-a-f2',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_626409af2',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_626409af2',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_626409af2_i1','kh_626409af2','/images/products/khaadi/khaadi-longline-button-kurta-6-26-409-a-f2-1.webp','Longline Button Kurta – 6-26-409-A-F2 — Khaadi 6-26-409-A-F2',428,997,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_626409af2_i2','kh_626409af2','/images/products/khaadi/khaadi-longline-button-kurta-6-26-409-a-f2-2.webp','Longline Button Kurta – 6-26-409-A-F2 — Khaadi 6-26-409-A-F2 (view 2)',463,1019,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_626409af2_i3','kh_626409af2','/images/products/khaadi/khaadi-longline-button-kurta-6-26-409-a-f2-3.webp','Longline Button Kurta – 6-26-409-A-F2 — Khaadi 6-26-409-A-F2 (view 3)',519,997,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409af2_xs','kh_626409af2','KH-6-26-409-A-F2-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409af2_xs_init','kh_626409af2_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409af2_s','kh_626409af2','KH-6-26-409-A-F2-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409af2_s_init','kh_626409af2_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409af2_m','kh_626409af2','KH-6-26-409-A-F2-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409af2_m_init','kh_626409af2_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409af2_l','kh_626409af2','KH-6-26-409-A-F2-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409af2_l_init','kh_626409af2_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409af2_xl','kh_626409af2','KH-6-26-409-A-F2-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409af2_xl_init','kh_626409af2_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 6-26-409-A-G1 · AED 109 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_626409ag1','Floral Longline Kurta – 6-26-409-A-G1','khaadi-floral-longline-kurta-6-26-409-a-g1','KH-6-26-409-A-G1','Khaadi floral longline kurta (2-Piece: kurta, pants). Article 6-26-409-A-G1.','Floral Longline Kurta by Khaadi.

- Article code: 6-26-409-A-G1
- Pieces: 2-Piece (kurta, pants)
- Fabric: Viscose Crepe
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),10900,NULL,10900,'Viscose Crepe','ACTIVE',true,false,false,'Floral Longline Kurta – 6-26-409-A-G1 | Khaadi UAE','Khaadi Floral Longline Kurta (6-26-409-A-G1) for AED 109. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 6-26-409-a-g1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_626409ag1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_626409ag1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_626409ag1_i1','kh_626409ag1','/images/products/khaadi/khaadi-floral-longline-kurta-6-26-409-a-g1-1.webp','Floral Longline Kurta – 6-26-409-A-G1 — Khaadi 6-26-409-A-G1',457,1011,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_626409ag1_i2','kh_626409ag1','/images/products/khaadi/khaadi-floral-longline-kurta-6-26-409-a-g1-2.webp','Floral Longline Kurta – 6-26-409-A-G1 — Khaadi 6-26-409-A-G1 (view 2)',541,1023,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_626409ag1_i3','kh_626409ag1','/images/products/khaadi/khaadi-floral-longline-kurta-6-26-409-a-g1-3.webp','Floral Longline Kurta – 6-26-409-A-G1 — Khaadi 6-26-409-A-G1 (view 3)',463,1032,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409ag1_xs','kh_626409ag1','KH-6-26-409-A-G1-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409ag1_s','kh_626409ag1','KH-6-26-409-A-G1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409ag1_s_init','kh_626409ag1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409ag1_m','kh_626409ag1','KH-6-26-409-A-G1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409ag1_m_init','kh_626409ag1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409ag1_l','kh_626409ag1','KH-6-26-409-A-G1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409ag1_l_init','kh_626409ag1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409ag1_xl','kh_626409ag1','KH-6-26-409-A-G1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409ag1_xl_init','kh_626409ag1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 6-26-409-A-H1 · AED 109 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_626409ah1','Longline V Neck Kurta – 6-26-409-A-H1','khaadi-longline-v-neck-kurta-6-26-409-a-h1','KH-6-26-409-A-H1','Khaadi longline v neck kurta (2-Piece: kurta, pants). Article 6-26-409-A-H1.','Longline V Neck Kurta by Khaadi.

- Article code: 6-26-409-A-H1
- Pieces: 2-Piece (kurta, pants)
- Fabric: Viscose Crepe
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),10900,NULL,10900,'Viscose Crepe','ACTIVE',true,false,false,'Longline V Neck Kurta – 6-26-409-A-H1 | Khaadi UAE','Khaadi Longline V Neck Kurta (6-26-409-A-H1) for AED 109. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 6-26-409-a-h1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_626409ah1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_626409ah1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_626409ah1_i1','kh_626409ah1','/images/products/khaadi/khaadi-longline-v-neck-kurta-6-26-409-a-h1-1.webp','Longline V Neck Kurta – 6-26-409-A-H1 — Khaadi 6-26-409-A-H1',506,971,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_626409ah1_i2','kh_626409ah1','/images/products/khaadi/khaadi-longline-v-neck-kurta-6-26-409-a-h1-2.webp','Longline V Neck Kurta – 6-26-409-A-H1 — Khaadi 6-26-409-A-H1 (view 2)',514,1009,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_626409ah1_i3','kh_626409ah1','/images/products/khaadi/khaadi-longline-v-neck-kurta-6-26-409-a-h1-3.webp','Longline V Neck Kurta – 6-26-409-A-H1 — Khaadi 6-26-409-A-H1 (view 3)',554,999,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409ah1_xs','kh_626409ah1','KH-6-26-409-A-H1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409ah1_xs_init','kh_626409ah1_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409ah1_s','kh_626409ah1','KH-6-26-409-A-H1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409ah1_s_init','kh_626409ah1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409ah1_m','kh_626409ah1','KH-6-26-409-A-H1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409ah1_m_init','kh_626409ah1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409ah1_l','kh_626409ah1','KH-6-26-409-A-H1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409ah1_l_init','kh_626409ah1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409ah1_xl','kh_626409ah1','KH-6-26-409-A-H1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409ah1_xl_init','kh_626409ah1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 6-26-409-A-J2 · AED 109 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_626409aj2','Solid V Neck Kurta – 6-26-409-A-J2','khaadi-solid-v-neck-kurta-6-26-409-a-j2','KH-6-26-409-A-J2','Khaadi solid v neck kurta (2-Piece: kurta, pants). Article 6-26-409-A-J2.','Solid V Neck Kurta by Khaadi.

- Article code: 6-26-409-A-J2
- Pieces: 2-Piece (kurta, pants)
- Fabric: Viscose Crepe
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),10900,NULL,10900,'Viscose Crepe','ACTIVE',true,false,false,'Solid V Neck Kurta – 6-26-409-A-J2 | Khaadi UAE','Khaadi Solid V Neck Kurta (6-26-409-A-J2) for AED 109. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 6-26-409-a-j2',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_626409aj2',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_626409aj2',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_626409aj2_i1','kh_626409aj2','/images/products/khaadi/khaadi-solid-v-neck-kurta-6-26-409-a-j2-1.webp','Solid V Neck Kurta – 6-26-409-A-J2 — Khaadi 6-26-409-A-J2',529,1001,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_626409aj2_i2','kh_626409aj2','/images/products/khaadi/khaadi-solid-v-neck-kurta-6-26-409-a-j2-2.webp','Solid V Neck Kurta – 6-26-409-A-J2 — Khaadi 6-26-409-A-J2 (view 2)',461,1016,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_626409aj2_i3','kh_626409aj2','/images/products/khaadi/khaadi-solid-v-neck-kurta-6-26-409-a-j2-3.webp','Solid V Neck Kurta – 6-26-409-A-J2 — Khaadi 6-26-409-A-J2 (view 3)',523,1022,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409aj2_xs','kh_626409aj2','KH-6-26-409-A-J2-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409aj2_xs_init','kh_626409aj2_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409aj2_s','kh_626409aj2','KH-6-26-409-A-J2-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409aj2_s_init','kh_626409aj2_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409aj2_m','kh_626409aj2','KH-6-26-409-A-J2-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409aj2_m_init','kh_626409aj2_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409aj2_l','kh_626409aj2','KH-6-26-409-A-J2-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409aj2_l_init','kh_626409aj2_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_626409aj2_xl','kh_626409aj2','KH-6-26-409-A-J2-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_626409aj2_xl_init','kh_626409aj2_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 2-26-421-A-A1 · AED 159 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_226421aa1','Kurta & Pants Suit – 2-26-421-A-A1','khaadi-kurta-pants-suit-2-26-421-a-a1','KH-2-26-421-A-A1','Khaadi kurta & pants suit (2-Piece: kurta, pants). Article 2-26-421-A-A1.','Kurta & Pants Suit by Khaadi.

- Article code: 2-26-421-A-A1
- Pieces: 2-Piece (kurta, pants)
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),15900,NULL,15900,NULL,'ACTIVE',true,false,false,'Kurta & Pants Suit – 2-26-421-A-A1 | Khaadi UAE','Khaadi Kurta & Pants Suit (2-26-421-A-A1) for AED 159. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 2-26-421-a-a1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226421aa1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226421aa1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226421aa1_i1','kh_226421aa1','/images/products/khaadi/khaadi-kurta-pants-suit-2-26-421-a-a1-1.webp','Kurta & Pants Suit – 2-26-421-A-A1 — Khaadi 2-26-421-A-A1',485,1011,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226421aa1_i2','kh_226421aa1','/images/products/khaadi/khaadi-kurta-pants-suit-2-26-421-a-a1-2.webp','Kurta & Pants Suit – 2-26-421-A-A1 — Khaadi 2-26-421-A-A1 (view 2)',561,1012,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226421aa1_i3','kh_226421aa1','/images/products/khaadi/khaadi-kurta-pants-suit-2-26-421-a-a1-3.webp','Kurta & Pants Suit – 2-26-421-A-A1 — Khaadi 2-26-421-A-A1 (view 3)',530,1027,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226421aa1_xs','kh_226421aa1','KH-2-26-421-A-A1-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226421aa1_s','kh_226421aa1','KH-2-26-421-A-A1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226421aa1_s_init','kh_226421aa1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226421aa1_m','kh_226421aa1','KH-2-26-421-A-A1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226421aa1_m_init','kh_226421aa1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226421aa1_l','kh_226421aa1','KH-2-26-421-A-A1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226421aa1_l_init','kh_226421aa1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226421aa1_xl','kh_226421aa1','KH-2-26-421-A-A1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226421aa1_xl_init','kh_226421aa1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 2-26-421-A-C1 · AED 129 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_226421ac1','Kurta & Pants Suit – 2-26-421-A-C1','khaadi-kurta-pants-suit-2-26-421-a-c1','KH-2-26-421-A-C1','Khaadi kurta & pants suit (2-Piece: kurta, pants). Article 2-26-421-A-C1.','Kurta & Pants Suit by Khaadi.

- Article code: 2-26-421-A-C1
- Pieces: 2-Piece (kurta, pants)
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),12900,NULL,12900,NULL,'ACTIVE',true,false,false,'Kurta & Pants Suit – 2-26-421-A-C1 | Khaadi UAE','Khaadi Kurta & Pants Suit (2-26-421-A-C1) for AED 129. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 2-26-421-a-c1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226421ac1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226421ac1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226421ac1_i1','kh_226421ac1','/images/products/khaadi/khaadi-kurta-pants-suit-2-26-421-a-c1-1.webp','Kurta & Pants Suit – 2-26-421-A-C1 — Khaadi 2-26-421-A-C1',569,1016,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226421ac1_i2','kh_226421ac1','/images/products/khaadi/khaadi-kurta-pants-suit-2-26-421-a-c1-2.webp','Kurta & Pants Suit – 2-26-421-A-C1 — Khaadi 2-26-421-A-C1 (view 2)',491,984,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226421ac1_i3','kh_226421ac1','/images/products/khaadi/khaadi-kurta-pants-suit-2-26-421-a-c1-3.webp','Kurta & Pants Suit – 2-26-421-A-C1 — Khaadi 2-26-421-A-C1 (view 3)',479,1034,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226421ac1_xs','kh_226421ac1','KH-2-26-421-A-C1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226421ac1_xs_init','kh_226421ac1_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226421ac1_s','kh_226421ac1','KH-2-26-421-A-C1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226421ac1_s_init','kh_226421ac1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226421ac1_m','kh_226421ac1','KH-2-26-421-A-C1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226421ac1_m_init','kh_226421ac1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226421ac1_l','kh_226421ac1','KH-2-26-421-A-C1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226421ac1_l_init','kh_226421ac1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226421ac1_xl','kh_226421ac1','KH-2-26-421-A-C1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226421ac1_xl_init','kh_226421ac1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 2-26-421-A-G1 · AED 129 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_226421ag1','Kurta & Shalwar Suit – 2-26-421-A-G1','khaadi-kurta-shalwar-suit-2-26-421-a-g1','KH-2-26-421-A-G1','Khaadi kurta & shalwar suit (2-Piece: kurta, shalwar). Article 2-26-421-A-G1.','Kurta & Shalwar Suit by Khaadi.

- Article code: 2-26-421-A-G1
- Pieces: 2-Piece (kurta, shalwar)
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),12900,NULL,12900,NULL,'ACTIVE',true,false,false,'Kurta & Shalwar Suit – 2-26-421-A-G1 | Khaadi UAE','Khaadi Kurta & Shalwar Suit (2-26-421-A-G1) for AED 129. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 2-26-421-a-g1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226421ag1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226421ag1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226421ag1_i1','kh_226421ag1','/images/products/khaadi/khaadi-kurta-shalwar-suit-2-26-421-a-g1-1.webp','Kurta & Shalwar Suit – 2-26-421-A-G1 — Khaadi 2-26-421-A-G1',480,960,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226421ag1_i2','kh_226421ag1','/images/products/khaadi/khaadi-kurta-shalwar-suit-2-26-421-a-g1-2.webp','Kurta & Shalwar Suit – 2-26-421-A-G1 — Khaadi 2-26-421-A-G1 (view 2)',537,1016,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226421ag1_i3','kh_226421ag1','/images/products/khaadi/khaadi-kurta-shalwar-suit-2-26-421-a-g1-3.webp','Kurta & Shalwar Suit – 2-26-421-A-G1 — Khaadi 2-26-421-A-G1 (view 3)',456,1028,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226421ag1_xs','kh_226421ag1','KH-2-26-421-A-G1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226421ag1_xs_init','kh_226421ag1_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226421ag1_s','kh_226421ag1','KH-2-26-421-A-G1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226421ag1_s_init','kh_226421ag1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226421ag1_m','kh_226421ag1','KH-2-26-421-A-G1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226421ag1_m_init','kh_226421ag1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226421ag1_l','kh_226421ag1','KH-2-26-421-A-G1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226421ag1_l_init','kh_226421ag1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226421ag1_xl','kh_226421ag1','KH-2-26-421-A-G1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226421ag1_xl_init','kh_226421ag1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 2-26-421-A-H1 · AED 89 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_226421ah1','Kurta & Pants Suit – 2-26-421-A-H1','khaadi-kurta-pants-suit-2-26-421-a-h1','KH-2-26-421-A-H1','Khaadi kurta & pants suit (2-Piece: kurta, pants). Article 2-26-421-A-H1.','Kurta & Pants Suit by Khaadi.

- Article code: 2-26-421-A-H1
- Pieces: 2-Piece (kurta, pants)
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),8900,NULL,8900,NULL,'ACTIVE',true,false,false,'Kurta & Pants Suit – 2-26-421-A-H1 | Khaadi UAE','Khaadi Kurta & Pants Suit (2-26-421-A-H1) for AED 89. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 2-26-421-a-h1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226421ah1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226421ah1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226421ah1_i1','kh_226421ah1','/images/products/khaadi/khaadi-kurta-pants-suit-2-26-421-a-h1-1.webp','Kurta & Pants Suit – 2-26-421-A-H1 — Khaadi 2-26-421-A-H1',509,995,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226421ah1_i2','kh_226421ah1','/images/products/khaadi/khaadi-kurta-pants-suit-2-26-421-a-h1-2.webp','Kurta & Pants Suit – 2-26-421-A-H1 — Khaadi 2-26-421-A-H1 (view 2)',495,1010,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226421ah1_i3','kh_226421ah1','/images/products/khaadi/khaadi-kurta-pants-suit-2-26-421-a-h1-3.webp','Kurta & Pants Suit – 2-26-421-A-H1 — Khaadi 2-26-421-A-H1 (view 3)',541,1003,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226421ah1_xs','kh_226421ah1','KH-2-26-421-A-H1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226421ah1_xs_init','kh_226421ah1_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226421ah1_s','kh_226421ah1','KH-2-26-421-A-H1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226421ah1_s_init','kh_226421ah1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226421ah1_m','kh_226421ah1','KH-2-26-421-A-H1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226421ah1_m_init','kh_226421ah1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226421ah1_l','kh_226421ah1','KH-2-26-421-A-H1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226421ah1_l_init','kh_226421ah1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226421ah1_xl','kh_226421ah1','KH-2-26-421-A-H1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226421ah1_xl_init','kh_226421ah1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- 1-26-420-B-H1A · AED 89 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126420bh1a','Long Band Collar Kurta – 1-26-420-B-H1A','khaadi-long-band-collar-kurta-1-26-420-b-h1a','KH-1-26-420-B-H1A','Khaadi long band collar kurta (2-Piece: kurta, pants). Article 1-26-420-B-H1A.','Long Band Collar Kurta by Khaadi.

- Article code: 1-26-420-B-H1A
- Pieces: 2-Piece (kurta, pants)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),8900,NULL,8900,'Khaddar','ACTIVE',true,false,false,'Long Band Collar Kurta – 1-26-420-B-H1A | Khaadi UAE','Khaadi Long Band Collar Kurta (1-26-420-B-H1A) for AED 89. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-420-b-h1a',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126420bh1a',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126420bh1a',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126420bh1a_i1','kh_126420bh1a','/images/products/khaadi/khaadi-long-band-collar-kurta-1-26-420-b-h1a-1.webp','Long Band Collar Kurta – 1-26-420-B-H1A — Khaadi 1-26-420-B-H1A',478,964,0);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126420bh1a_xs','kh_126420bh1a','KH-1-26-420-B-H1A-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126420bh1a_s','kh_126420bh1a','KH-1-26-420-B-H1A-S','S',0,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126420bh1a_m','kh_126420bh1a','KH-1-26-420-B-H1A-M','M',0,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126420bh1a_l','kh_126420bh1a','KH-1-26-420-B-H1A-L','L',0,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126420bh1a_xl','kh_126420bh1a','KH-1-26-420-B-H1A-XL','XL',0,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));

-- 1-26-420-B-H2A · AED 129 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_126420bh2a','Sleeveless Long Kurta – 1-26-420-B-H2A','khaadi-sleeveless-long-kurta-1-26-420-b-h2a','KH-1-26-420-B-H2A','Khaadi sleeveless long kurta (2-Piece: kurta, pants). Article 1-26-420-B-H2A.','Sleeveless Long Kurta by Khaadi.

- Article code: 1-26-420-B-H2A
- Pieces: 2-Piece (kurta, pants)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),12900,NULL,12900,'Khaddar','ACTIVE',true,false,false,'Sleeveless Long Kurta – 1-26-420-B-H2A | Khaadi UAE','Khaadi Sleeveless Long Kurta (1-26-420-B-H2A) for AED 129. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, 1-26-420-b-h2a',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126420bh2a',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126420bh2a',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126420bh2a_i1','kh_126420bh2a','/images/products/khaadi/khaadi-sleeveless-long-kurta-1-26-420-b-h2a-1.webp','Sleeveless Long Kurta – 1-26-420-B-H2A — Khaadi 1-26-420-B-H2A',539,1030,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126420bh2a_i2','kh_126420bh2a','/images/products/khaadi/khaadi-sleeveless-long-kurta-1-26-420-b-h2a-2.webp','Sleeveless Long Kurta – 1-26-420-B-H2A — Khaadi 1-26-420-B-H2A (view 2)',484,966,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126420bh2a_i3','kh_126420bh2a','/images/products/khaadi/khaadi-sleeveless-long-kurta-1-26-420-b-h2a-3.webp','Sleeveless Long Kurta – 1-26-420-B-H2A — Khaadi 1-26-420-B-H2A (view 3)',506,1009,2);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126420bh2a_i4','kh_126420bh2a','/images/products/khaadi/khaadi-sleeveless-long-kurta-1-26-420-b-h2a-4.webp','Sleeveless Long Kurta – 1-26-420-B-H2A — Khaadi 1-26-420-B-H2A (view 4)',628,967,3);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126420bh2a_xs','kh_126420bh2a','KH-1-26-420-B-H2A-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126420bh2a_s','kh_126420bh2a','KH-1-26-420-B-H2A-S','S',0,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126420bh2a_m','kh_126420bh2a','KH-1-26-420-B-H2A-M','M',0,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126420bh2a_l','kh_126420bh2a','KH-1-26-420-B-H2A-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126420bh2a_l_init','kh_126420bh2a_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126420bh2a_xl','kh_126420bh2a','KH-1-26-420-B-H2A-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126420bh2a_xl_init','kh_126420bh2a_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- T-A1H1-26-411FA · AED 129 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta1h126411fa','3 Piece Set – T-A1H1-26-411FA','khaadi-3-piece-set-t-a1h1-26-411fa','KH-T-A1H1-26-411FA','Khaadi 3 piece set (3-Piece: kurta, pants, dupatta). Article T-A1H1-26-411FA.','3 Piece Set by Khaadi.

- Article code: T-A1H1-26-411FA
- Pieces: 3-Piece (kurta, pants, dupatta)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),12900,NULL,12900,'Khaddar','ACTIVE',true,false,false,'3 Piece Set – T-A1H1-26-411FA | Khaadi UAE','Khaadi 3 Piece Set (T-A1H1-26-411FA) for AED 129. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a1h1-26-411fa',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1h126411fa',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1h126411fa',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1h126411fa',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1h126411fa_i1','kh_ta1h126411fa','/images/products/khaadi/khaadi-3-piece-set-t-a1h1-26-411fa-1.webp','3 Piece Set – T-A1H1-26-411FA — Khaadi T-A1H1-26-411FA',607,980,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1h126411fa_i2','kh_ta1h126411fa','/images/products/khaadi/khaadi-3-piece-set-t-a1h1-26-411fa-2.webp','3 Piece Set – T-A1H1-26-411FA — Khaadi T-A1H1-26-411FA (view 2)',453,1015,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1h126411fa_i3','kh_ta1h126411fa','/images/products/khaadi/khaadi-3-piece-set-t-a1h1-26-411fa-3.webp','3 Piece Set – T-A1H1-26-411FA — Khaadi T-A1H1-26-411FA (view 3)',505,984,2);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1h126411fa_i4','kh_ta1h126411fa','/images/products/khaadi/khaadi-3-piece-set-t-a1h1-26-411fa-4.webp','3 Piece Set – T-A1H1-26-411FA — Khaadi T-A1H1-26-411FA (view 4)',558,1008,3);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1h126411fa_i5','kh_ta1h126411fa','/images/products/khaadi/khaadi-3-piece-set-t-a1h1-26-411fa-5.webp','3 Piece Set – T-A1H1-26-411FA — Khaadi T-A1H1-26-411FA (view 5)',597,994,4);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fa_xs','kh_ta1h126411fa','KH-T-A1H1-26-411FA-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fa_s','kh_ta1h126411fa','KH-T-A1H1-26-411FA-S','S',0,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fa_m','kh_ta1h126411fa','KH-T-A1H1-26-411FA-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1h126411fa_m_init','kh_ta1h126411fa_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fa_l','kh_ta1h126411fa','KH-T-A1H1-26-411FA-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1h126411fa_l_init','kh_ta1h126411fa_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fa_xl','kh_ta1h126411fa','KH-T-A1H1-26-411FA-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1h126411fa_xl_init','kh_ta1h126411fa_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- T-A1H1-26-411FC · AED 129 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta1h126411fc','3 Piece Set – T-A1H1-26-411FC','khaadi-3-piece-set-t-a1h1-26-411fc','KH-T-A1H1-26-411FC','Khaadi 3 piece set (3-Piece: kurta, pants, dupatta). Article T-A1H1-26-411FC.','3 Piece Set by Khaadi.

- Article code: T-A1H1-26-411FC
- Pieces: 3-Piece (kurta, pants, dupatta)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),12900,NULL,12900,'Khaddar','ACTIVE',true,false,false,'3 Piece Set – T-A1H1-26-411FC | Khaadi UAE','Khaadi 3 Piece Set (T-A1H1-26-411FC) for AED 129. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a1h1-26-411fc',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1h126411fc',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1h126411fc',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1h126411fc',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1h126411fc_i1','kh_ta1h126411fc','/images/products/khaadi/khaadi-3-piece-set-t-a1h1-26-411fc-1.webp','3 Piece Set – T-A1H1-26-411FC — Khaadi T-A1H1-26-411FC',549,917,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1h126411fc_i2','kh_ta1h126411fc','/images/products/khaadi/khaadi-3-piece-set-t-a1h1-26-411fc-2.webp','3 Piece Set – T-A1H1-26-411FC — Khaadi T-A1H1-26-411FC (view 2)',505,1002,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1h126411fc_i3','kh_ta1h126411fc','/images/products/khaadi/khaadi-3-piece-set-t-a1h1-26-411fc-3.webp','3 Piece Set – T-A1H1-26-411FC — Khaadi T-A1H1-26-411FC (view 3)',532,992,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fc_xs','kh_ta1h126411fc','KH-T-A1H1-26-411FC-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fc_s','kh_ta1h126411fc','KH-T-A1H1-26-411FC-S','S',0,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fc_m','kh_ta1h126411fc','KH-T-A1H1-26-411FC-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1h126411fc_m_init','kh_ta1h126411fc_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fc_l','kh_ta1h126411fc','KH-T-A1H1-26-411FC-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1h126411fc_l_init','kh_ta1h126411fc_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fc_xl','kh_ta1h126411fc','KH-T-A1H1-26-411FC-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1h126411fc_xl_init','kh_ta1h126411fc_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- T-A1H1-26-411FD · AED 129 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta1h126411fd','3 Piece Set – T-A1H1-26-411FD','khaadi-3-piece-set-t-a1h1-26-411fd','KH-T-A1H1-26-411FD','Khaadi 3 piece set (3-Piece: kurta, pants, dupatta). Article T-A1H1-26-411FD.','3 Piece Set by Khaadi.

- Article code: T-A1H1-26-411FD
- Pieces: 3-Piece (kurta, pants, dupatta)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),12900,NULL,12900,'Khaddar','ACTIVE',true,false,false,'3 Piece Set – T-A1H1-26-411FD | Khaadi UAE','Khaadi 3 Piece Set (T-A1H1-26-411FD) for AED 129. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a1h1-26-411fd',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1h126411fd',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1h126411fd',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1h126411fd',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1h126411fd_i1','kh_ta1h126411fd','/images/products/khaadi/khaadi-3-piece-set-t-a1h1-26-411fd-1.webp','3 Piece Set – T-A1H1-26-411FD — Khaadi T-A1H1-26-411FD',564,976,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1h126411fd_i2','kh_ta1h126411fd','/images/products/khaadi/khaadi-3-piece-set-t-a1h1-26-411fd-2.webp','3 Piece Set – T-A1H1-26-411FD — Khaadi T-A1H1-26-411FD (view 2)',499,980,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1h126411fd_i3','kh_ta1h126411fd','/images/products/khaadi/khaadi-3-piece-set-t-a1h1-26-411fd-3.webp','3 Piece Set – T-A1H1-26-411FD — Khaadi T-A1H1-26-411FD (view 3)',478,1019,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fd_xs','kh_ta1h126411fd','KH-T-A1H1-26-411FD-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fd_s','kh_ta1h126411fd','KH-T-A1H1-26-411FD-S','S',0,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fd_m','kh_ta1h126411fd','KH-T-A1H1-26-411FD-M','M',0,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fd_l','kh_ta1h126411fd','KH-T-A1H1-26-411FD-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1h126411fd_l_init','kh_ta1h126411fd_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fd_xl','kh_ta1h126411fd','KH-T-A1H1-26-411FD-XL','XL',0,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));

-- T-A1H1-26-411FF · AED 139 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta1h126411ff','3 Piece Set – T-A1H1-26-411FF','khaadi-3-piece-set-t-a1h1-26-411ff','KH-T-A1H1-26-411FF','Khaadi 3 piece set (3-Piece: kurta, pants, dupatta). Article T-A1H1-26-411FF.','3 Piece Set by Khaadi.

- Article code: T-A1H1-26-411FF
- Pieces: 3-Piece (kurta, pants, dupatta)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),13900,NULL,13900,'Khaddar','ACTIVE',true,false,false,'3 Piece Set – T-A1H1-26-411FF | Khaadi UAE','Khaadi 3 Piece Set (T-A1H1-26-411FF) for AED 139. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a1h1-26-411ff',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1h126411ff',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1h126411ff',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1h126411ff',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1h126411ff_i1','kh_ta1h126411ff','/images/products/khaadi/khaadi-3-piece-set-t-a1h1-26-411ff-1.webp','3 Piece Set – T-A1H1-26-411FF — Khaadi T-A1H1-26-411FF',627,958,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1h126411ff_i2','kh_ta1h126411ff','/images/products/khaadi/khaadi-3-piece-set-t-a1h1-26-411ff-2.webp','3 Piece Set – T-A1H1-26-411FF — Khaadi T-A1H1-26-411FF (view 2)',512,996,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1h126411ff_i3','kh_ta1h126411ff','/images/products/khaadi/khaadi-3-piece-set-t-a1h1-26-411ff-3.webp','3 Piece Set – T-A1H1-26-411FF — Khaadi T-A1H1-26-411FF (view 3)',566,1010,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411ff_xs','kh_ta1h126411ff','KH-T-A1H1-26-411FF-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411ff_s','kh_ta1h126411ff','KH-T-A1H1-26-411FF-S','S',0,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411ff_m','kh_ta1h126411ff','KH-T-A1H1-26-411FF-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1h126411ff_m_init','kh_ta1h126411ff_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411ff_l','kh_ta1h126411ff','KH-T-A1H1-26-411FF-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1h126411ff_l_init','kh_ta1h126411ff_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411ff_xl','kh_ta1h126411ff','KH-T-A1H1-26-411FF-XL','XL',0,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));

-- T-A1H1-26-411FH · AED 139 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta1h126411fh','3 Piece Set – T-A1H1-26-411FH','khaadi-3-piece-set-t-a1h1-26-411fh','KH-T-A1H1-26-411FH','Khaadi 3 piece set (3-Piece: kurta, pants, dupatta). Article T-A1H1-26-411FH.','3 Piece Set by Khaadi.

- Article code: T-A1H1-26-411FH
- Pieces: 3-Piece (kurta, pants, dupatta)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),13900,NULL,13900,'Khaddar','ACTIVE',true,false,false,'3 Piece Set – T-A1H1-26-411FH | Khaadi UAE','Khaadi 3 Piece Set (T-A1H1-26-411FH) for AED 139. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a1h1-26-411fh',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1h126411fh',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1h126411fh',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1h126411fh',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1h126411fh_i1','kh_ta1h126411fh','/images/products/khaadi/khaadi-3-piece-set-t-a1h1-26-411fh-1.webp','3 Piece Set – T-A1H1-26-411FH — Khaadi T-A1H1-26-411FH',570,1006,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1h126411fh_i2','kh_ta1h126411fh','/images/products/khaadi/khaadi-3-piece-set-t-a1h1-26-411fh-2.webp','3 Piece Set – T-A1H1-26-411FH — Khaadi T-A1H1-26-411FH (view 2)',514,1018,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1h126411fh_i3','kh_ta1h126411fh','/images/products/khaadi/khaadi-3-piece-set-t-a1h1-26-411fh-3.webp','3 Piece Set – T-A1H1-26-411FH — Khaadi T-A1H1-26-411FH (view 3)',554,1006,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fh_xs','kh_ta1h126411fh','KH-T-A1H1-26-411FH-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1h126411fh_xs_init','kh_ta1h126411fh_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fh_s','kh_ta1h126411fh','KH-T-A1H1-26-411FH-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1h126411fh_s_init','kh_ta1h126411fh_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fh_m','kh_ta1h126411fh','KH-T-A1H1-26-411FH-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1h126411fh_m_init','kh_ta1h126411fh_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fh_l','kh_ta1h126411fh','KH-T-A1H1-26-411FH-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1h126411fh_l_init','kh_ta1h126411fh_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fh_xl','kh_ta1h126411fh','KH-T-A1H1-26-411FH-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1h126411fh_xl_init','kh_ta1h126411fh_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- T-A1H1-26-411FJ · AED 139 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta1h126411fj','3 Piece Set – T-A1H1-26-411FJ','khaadi-3-piece-set-t-a1h1-26-411fj','KH-T-A1H1-26-411FJ','Khaadi 3 piece set (3-Piece: kurta, pants, dupatta). Article T-A1H1-26-411FJ.','3 Piece Set by Khaadi.

- Article code: T-A1H1-26-411FJ
- Pieces: 3-Piece (kurta, pants, dupatta)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),13900,NULL,13900,'Khaddar','ACTIVE',true,false,false,'3 Piece Set – T-A1H1-26-411FJ | Khaadi UAE','Khaadi 3 Piece Set (T-A1H1-26-411FJ) for AED 139. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a1h1-26-411fj',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1h126411fj',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1h126411fj',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1h126411fj',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1h126411fj_i1','kh_ta1h126411fj','/images/products/khaadi/khaadi-3-piece-set-t-a1h1-26-411fj-1.webp','3 Piece Set – T-A1H1-26-411FJ — Khaadi T-A1H1-26-411FJ',594,989,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1h126411fj_i2','kh_ta1h126411fj','/images/products/khaadi/khaadi-3-piece-set-t-a1h1-26-411fj-2.webp','3 Piece Set – T-A1H1-26-411FJ — Khaadi T-A1H1-26-411FJ (view 2)',532,1018,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1h126411fj_i3','kh_ta1h126411fj','/images/products/khaadi/khaadi-3-piece-set-t-a1h1-26-411fj-3.webp','3 Piece Set – T-A1H1-26-411FJ — Khaadi T-A1H1-26-411FJ (view 3)',458,988,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fj_xs','kh_ta1h126411fj','KH-T-A1H1-26-411FJ-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fj_s','kh_ta1h126411fj','KH-T-A1H1-26-411FJ-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1h126411fj_s_init','kh_ta1h126411fj_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fj_m','kh_ta1h126411fj','KH-T-A1H1-26-411FJ-M','M',0,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fj_l','kh_ta1h126411fj','KH-T-A1H1-26-411FJ-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1h126411fj_l_init','kh_ta1h126411fj_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fj_xl','kh_ta1h126411fj','KH-T-A1H1-26-411FJ-XL','XL',0,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));

-- T-A1H1-26-411FK · AED 139 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta1h126411fk','3 Piece Set – T-A1H1-26-411FK','khaadi-3-piece-set-t-a1h1-26-411fk','KH-T-A1H1-26-411FK','Khaadi 3 piece set (3-Piece: kurta, pants, dupatta). Article T-A1H1-26-411FK.','3 Piece Set by Khaadi.

- Article code: T-A1H1-26-411FK
- Pieces: 3-Piece (kurta, pants, dupatta)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),13900,NULL,13900,'Khaddar','ACTIVE',true,false,false,'3 Piece Set – T-A1H1-26-411FK | Khaadi UAE','Khaadi 3 Piece Set (T-A1H1-26-411FK) for AED 139. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a1h1-26-411fk',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1h126411fk',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1h126411fk',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1h126411fk',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1h126411fk_i1','kh_ta1h126411fk','/images/products/khaadi/khaadi-3-piece-set-t-a1h1-26-411fk-1.webp','3 Piece Set – T-A1H1-26-411FK — Khaadi T-A1H1-26-411FK',588,1006,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1h126411fk_i2','kh_ta1h126411fk','/images/products/khaadi/khaadi-3-piece-set-t-a1h1-26-411fk-2.webp','3 Piece Set – T-A1H1-26-411FK — Khaadi T-A1H1-26-411FK (view 2)',578,1014,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1h126411fk_i3','kh_ta1h126411fk','/images/products/khaadi/khaadi-3-piece-set-t-a1h1-26-411fk-3.webp','3 Piece Set – T-A1H1-26-411FK — Khaadi T-A1H1-26-411FK (view 3)',504,998,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fk_xs','kh_ta1h126411fk','KH-T-A1H1-26-411FK-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1h126411fk_xs_init','kh_ta1h126411fk_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fk_s','kh_ta1h126411fk','KH-T-A1H1-26-411FK-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1h126411fk_s_init','kh_ta1h126411fk_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fk_m','kh_ta1h126411fk','KH-T-A1H1-26-411FK-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1h126411fk_m_init','kh_ta1h126411fk_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fk_l','kh_ta1h126411fk','KH-T-A1H1-26-411FK-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1h126411fk_l_init','kh_ta1h126411fk_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fk_xl','kh_ta1h126411fk','KH-T-A1H1-26-411FK-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1h126411fk_xl_init','kh_ta1h126411fk_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- T-A1H1-26-411FL · AED 139 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta1h126411fl','3 Piece Set – T-A1H1-26-411FL','khaadi-3-piece-set-t-a1h1-26-411fl','KH-T-A1H1-26-411FL','Khaadi 3 piece set (3-Piece: kurta, pants, dupatta). Article T-A1H1-26-411FL.','3 Piece Set by Khaadi.

- Article code: T-A1H1-26-411FL
- Pieces: 3-Piece (kurta, pants, dupatta)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),13900,NULL,13900,'Khaddar','ACTIVE',true,false,false,'3 Piece Set – T-A1H1-26-411FL | Khaadi UAE','Khaadi 3 Piece Set (T-A1H1-26-411FL) for AED 139. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a1h1-26-411fl',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1h126411fl',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1h126411fl',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1h126411fl',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1h126411fl_i1','kh_ta1h126411fl','/images/products/khaadi/khaadi-3-piece-set-t-a1h1-26-411fl-1.webp','3 Piece Set – T-A1H1-26-411FL — Khaadi T-A1H1-26-411FL',576,993,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1h126411fl_i2','kh_ta1h126411fl','/images/products/khaadi/khaadi-3-piece-set-t-a1h1-26-411fl-2.webp','3 Piece Set – T-A1H1-26-411FL — Khaadi T-A1H1-26-411FL (view 2)',604,1010,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1h126411fl_i3','kh_ta1h126411fl','/images/products/khaadi/khaadi-3-piece-set-t-a1h1-26-411fl-3.webp','3 Piece Set – T-A1H1-26-411FL — Khaadi T-A1H1-26-411FL (view 3)',567,964,2);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1h126411fl_i4','kh_ta1h126411fl','/images/products/khaadi/khaadi-3-piece-set-t-a1h1-26-411fl-4.webp','3 Piece Set – T-A1H1-26-411FL — Khaadi T-A1H1-26-411FL (view 4)',476,1004,3);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fl_xs','kh_ta1h126411fl','KH-T-A1H1-26-411FL-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fl_s','kh_ta1h126411fl','KH-T-A1H1-26-411FL-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1h126411fl_s_init','kh_ta1h126411fl_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fl_m','kh_ta1h126411fl','KH-T-A1H1-26-411FL-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1h126411fl_m_init','kh_ta1h126411fl_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fl_l','kh_ta1h126411fl','KH-T-A1H1-26-411FL-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1h126411fl_l_init','kh_ta1h126411fl_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1h126411fl_xl','kh_ta1h126411fl','KH-T-A1H1-26-411FL-XL','XL',0,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));

-- T-A1J1-26-413FA1 · AED 139 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta1j126413fa1','3 Piece Set – T-A1J1-26-413FA1','khaadi-3-piece-set-t-a1j1-26-413fa1','KH-T-A1J1-26-413FA1','Khaadi 3 piece set (3-Piece: kurta, pants, dupatta). Article T-A1J1-26-413FA1.','3 Piece Set by Khaadi.

- Article code: T-A1J1-26-413FA1
- Pieces: 3-Piece (kurta, pants, dupatta)
- Fabric: Light Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),13900,NULL,13900,'Light Khaddar','ACTIVE',true,false,false,'3 Piece Set – T-A1J1-26-413FA1 | Khaadi UAE','Khaadi 3 Piece Set (T-A1J1-26-413FA1) for AED 139. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a1j1-26-413fa1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1j126413fa1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1j126413fa1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1j126413fa1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1j126413fa1_i1','kh_ta1j126413fa1','/images/products/khaadi/khaadi-3-piece-set-t-a1j1-26-413fa1-1.webp','3 Piece Set – T-A1J1-26-413FA1 — Khaadi T-A1J1-26-413FA1',475,1030,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1j126413fa1_i2','kh_ta1j126413fa1','/images/products/khaadi/khaadi-3-piece-set-t-a1j1-26-413fa1-2.webp','3 Piece Set – T-A1J1-26-413FA1 — Khaadi T-A1J1-26-413FA1 (view 2)',511,1001,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1j126413fa1_i3','kh_ta1j126413fa1','/images/products/khaadi/khaadi-3-piece-set-t-a1j1-26-413fa1-3.webp','3 Piece Set – T-A1J1-26-413FA1 — Khaadi T-A1J1-26-413FA1 (view 3)',510,1003,2);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1j126413fa1_i4','kh_ta1j126413fa1','/images/products/khaadi/khaadi-3-piece-set-t-a1j1-26-413fa1-4.webp','3 Piece Set – T-A1J1-26-413FA1 — Khaadi T-A1J1-26-413FA1 (view 4)',501,991,3);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1j126413fa1_xs','kh_ta1j126413fa1','KH-T-A1J1-26-413FA1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1j126413fa1_xs_init','kh_ta1j126413fa1_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1j126413fa1_s','kh_ta1j126413fa1','KH-T-A1J1-26-413FA1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1j126413fa1_s_init','kh_ta1j126413fa1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1j126413fa1_m','kh_ta1j126413fa1','KH-T-A1J1-26-413FA1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1j126413fa1_m_init','kh_ta1j126413fa1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1j126413fa1_l','kh_ta1j126413fa1','KH-T-A1J1-26-413FA1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1j126413fa1_l_init','kh_ta1j126413fa1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1j126413fa1_xl','kh_ta1j126413fa1','KH-T-A1J1-26-413FA1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1j126413fa1_xl_init','kh_ta1j126413fa1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- T-A1J1-26-413FB1 · AED 139 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta1j126413fb1','3 Piece Set – T-A1J1-26-413FB1','khaadi-3-piece-set-t-a1j1-26-413fb1','KH-T-A1J1-26-413FB1','Khaadi 3 piece set (3-Piece: kurta, pants, dupatta). Article T-A1J1-26-413FB1.','3 Piece Set by Khaadi.

- Article code: T-A1J1-26-413FB1
- Pieces: 3-Piece (kurta, pants, dupatta)
- Fabric: Light Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),13900,NULL,13900,'Light Khaddar','ACTIVE',true,false,false,'3 Piece Set – T-A1J1-26-413FB1 | Khaadi UAE','Khaadi 3 Piece Set (T-A1J1-26-413FB1) for AED 139. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a1j1-26-413fb1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1j126413fb1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1j126413fb1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1j126413fb1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1j126413fb1_i1','kh_ta1j126413fb1','/images/products/khaadi/khaadi-3-piece-set-t-a1j1-26-413fb1-1.webp','3 Piece Set – T-A1J1-26-413FB1 — Khaadi T-A1J1-26-413FB1',533,983,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1j126413fb1_i2','kh_ta1j126413fb1','/images/products/khaadi/khaadi-3-piece-set-t-a1j1-26-413fb1-2.webp','3 Piece Set – T-A1J1-26-413FB1 — Khaadi T-A1J1-26-413FB1 (view 2)',602,993,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1j126413fb1_i3','kh_ta1j126413fb1','/images/products/khaadi/khaadi-3-piece-set-t-a1j1-26-413fb1-3.webp','3 Piece Set – T-A1J1-26-413FB1 — Khaadi T-A1J1-26-413FB1 (view 3)',534,990,2);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1j126413fb1_i4','kh_ta1j126413fb1','/images/products/khaadi/khaadi-3-piece-set-t-a1j1-26-413fb1-4.webp','3 Piece Set – T-A1J1-26-413FB1 — Khaadi T-A1J1-26-413FB1 (view 4)',492,984,3);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1j126413fb1_xs','kh_ta1j126413fb1','KH-T-A1J1-26-413FB1-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1j126413fb1_s','kh_ta1j126413fb1','KH-T-A1J1-26-413FB1-S','S',0,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1j126413fb1_m','kh_ta1j126413fb1','KH-T-A1J1-26-413FB1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1j126413fb1_m_init','kh_ta1j126413fb1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1j126413fb1_l','kh_ta1j126413fb1','KH-T-A1J1-26-413FB1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1j126413fb1_l_init','kh_ta1j126413fb1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1j126413fb1_xl','kh_ta1j126413fb1','KH-T-A1J1-26-413FB1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1j126413fb1_xl_init','kh_ta1j126413fb1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- T-A1J1-26-413FE1 · AED 139 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta1j126413fe1','3 Piece Set – T-A1J1-26-413FE1','khaadi-3-piece-set-t-a1j1-26-413fe1','KH-T-A1J1-26-413FE1','Khaadi 3 piece set (3-Piece: kurta, pants, dupatta). Article T-A1J1-26-413FE1.','3 Piece Set by Khaadi.

- Article code: T-A1J1-26-413FE1
- Pieces: 3-Piece (kurta, pants, dupatta)
- Fabric: Light Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),13900,NULL,13900,'Light Khaddar','ACTIVE',true,false,false,'3 Piece Set – T-A1J1-26-413FE1 | Khaadi UAE','Khaadi 3 Piece Set (T-A1J1-26-413FE1) for AED 139. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a1j1-26-413fe1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1j126413fe1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1j126413fe1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1j126413fe1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1j126413fe1_i1','kh_ta1j126413fe1','/images/products/khaadi/khaadi-3-piece-set-t-a1j1-26-413fe1-1.webp','3 Piece Set – T-A1J1-26-413FE1 — Khaadi T-A1J1-26-413FE1',556,1008,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1j126413fe1_i2','kh_ta1j126413fe1','/images/products/khaadi/khaadi-3-piece-set-t-a1j1-26-413fe1-2.webp','3 Piece Set – T-A1J1-26-413FE1 — Khaadi T-A1J1-26-413FE1 (view 2)',547,1001,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1j126413fe1_i3','kh_ta1j126413fe1','/images/products/khaadi/khaadi-3-piece-set-t-a1j1-26-413fe1-3.webp','3 Piece Set – T-A1J1-26-413FE1 — Khaadi T-A1J1-26-413FE1 (view 3)',574,1007,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1j126413fe1_xs','kh_ta1j126413fe1','KH-T-A1J1-26-413FE1-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1j126413fe1_s','kh_ta1j126413fe1','KH-T-A1J1-26-413FE1-S','S',0,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1j126413fe1_m','kh_ta1j126413fe1','KH-T-A1J1-26-413FE1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1j126413fe1_m_init','kh_ta1j126413fe1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1j126413fe1_l','kh_ta1j126413fe1','KH-T-A1J1-26-413FE1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1j126413fe1_l_init','kh_ta1j126413fe1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1j126413fe1_xl','kh_ta1j126413fe1','KH-T-A1J1-26-413FE1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1j126413fe1_xl_init','kh_ta1j126413fe1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- T-A1J1-26-413FG2 · AED 139 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta1j126413fg2','3 Piece Set – T-A1J1-26-413FG2','khaadi-3-piece-set-t-a1j1-26-413fg2','KH-T-A1J1-26-413FG2','Khaadi 3 piece set (3-Piece: kurta, pants, dupatta). Article T-A1J1-26-413FG2.','3 Piece Set by Khaadi.

- Article code: T-A1J1-26-413FG2
- Pieces: 3-Piece (kurta, pants, dupatta)
- Fabric: Light Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),13900,NULL,13900,'Light Khaddar','ACTIVE',true,false,false,'3 Piece Set – T-A1J1-26-413FG2 | Khaadi UAE','Khaadi 3 Piece Set (T-A1J1-26-413FG2) for AED 139. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a1j1-26-413fg2',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1j126413fg2',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1j126413fg2',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1j126413fg2',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1j126413fg2_i1','kh_ta1j126413fg2','/images/products/khaadi/khaadi-3-piece-set-t-a1j1-26-413fg2-1.webp','3 Piece Set – T-A1J1-26-413FG2 — Khaadi T-A1J1-26-413FG2',543,1017,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1j126413fg2_i2','kh_ta1j126413fg2','/images/products/khaadi/khaadi-3-piece-set-t-a1j1-26-413fg2-2.webp','3 Piece Set – T-A1J1-26-413FG2 — Khaadi T-A1J1-26-413FG2 (view 2)',595,1006,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1j126413fg2_i3','kh_ta1j126413fg2','/images/products/khaadi/khaadi-3-piece-set-t-a1j1-26-413fg2-3.webp','3 Piece Set – T-A1J1-26-413FG2 — Khaadi T-A1J1-26-413FG2 (view 3)',548,992,2);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1j126413fg2_i4','kh_ta1j126413fg2','/images/products/khaadi/khaadi-3-piece-set-t-a1j1-26-413fg2-4.webp','3 Piece Set – T-A1J1-26-413FG2 — Khaadi T-A1J1-26-413FG2 (view 4)',573,982,3);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1j126413fg2_i5','kh_ta1j126413fg2','/images/products/khaadi/khaadi-3-piece-set-t-a1j1-26-413fg2-5.webp','3 Piece Set – T-A1J1-26-413FG2 — Khaadi T-A1J1-26-413FG2 (view 5)',558,980,4);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1j126413fg2_i6','kh_ta1j126413fg2','/images/products/khaadi/khaadi-3-piece-set-t-a1j1-26-413fg2-6.webp','3 Piece Set – T-A1J1-26-413FG2 — Khaadi T-A1J1-26-413FG2 (view 6)',550,979,5);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1j126413fg2_xs','kh_ta1j126413fg2','KH-T-A1J1-26-413FG2-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1j126413fg2_s','kh_ta1j126413fg2','KH-T-A1J1-26-413FG2-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1j126413fg2_s_init','kh_ta1j126413fg2_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1j126413fg2_m','kh_ta1j126413fg2','KH-T-A1J1-26-413FG2-M','M',0,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1j126413fg2_l','kh_ta1j126413fg2','KH-T-A1J1-26-413FG2-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1j126413fg2_l_init','kh_ta1j126413fg2_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1j126413fg2_xl','kh_ta1j126413fg2','KH-T-A1J1-26-413FG2-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1j126413fg2_xl_init','kh_ta1j126413fg2_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- T-A1J1-26-413FI1 · AED 89 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta1j126413fi1','3 Piece Set – T-A1J1-26-413FI1','khaadi-3-piece-set-t-a1j1-26-413fi1','KH-T-A1J1-26-413FI1','Khaadi 3 piece set (3-Piece: kurta, pants, dupatta). Article T-A1J1-26-413FI1.','3 Piece Set by Khaadi.

- Article code: T-A1J1-26-413FI1
- Pieces: 3-Piece (kurta, pants, dupatta)
- Fabric: Light Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),8900,NULL,8900,'Light Khaddar','ACTIVE',true,false,false,'3 Piece Set – T-A1J1-26-413FI1 | Khaadi UAE','Khaadi 3 Piece Set (T-A1J1-26-413FI1) for AED 89. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a1j1-26-413fi1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1j126413fi1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1j126413fi1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1j126413fi1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1j126413fi1_i1','kh_ta1j126413fi1','/images/products/khaadi/khaadi-3-piece-set-t-a1j1-26-413fi1-1.webp','3 Piece Set – T-A1J1-26-413FI1 — Khaadi T-A1J1-26-413FI1',606,1013,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1j126413fi1_i2','kh_ta1j126413fi1','/images/products/khaadi/khaadi-3-piece-set-t-a1j1-26-413fi1-2.webp','3 Piece Set – T-A1J1-26-413FI1 — Khaadi T-A1J1-26-413FI1 (view 2)',527,970,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1j126413fi1_i3','kh_ta1j126413fi1','/images/products/khaadi/khaadi-3-piece-set-t-a1j1-26-413fi1-3.webp','3 Piece Set – T-A1J1-26-413FI1 — Khaadi T-A1J1-26-413FI1 (view 3)',553,993,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1j126413fi1_xs','kh_ta1j126413fi1','KH-T-A1J1-26-413FI1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1j126413fi1_xs_init','kh_ta1j126413fi1_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1j126413fi1_s','kh_ta1j126413fi1','KH-T-A1J1-26-413FI1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1j126413fi1_s_init','kh_ta1j126413fi1_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1j126413fi1_m','kh_ta1j126413fi1','KH-T-A1J1-26-413FI1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1j126413fi1_m_init','kh_ta1j126413fi1_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1j126413fi1_l','kh_ta1j126413fi1','KH-T-A1J1-26-413FI1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1j126413fi1_l_init','kh_ta1j126413fi1_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1j126413fi1_xl','kh_ta1j126413fi1','KH-T-A1J1-26-413FI1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1j126413fi1_xl_init','kh_ta1j126413fi1_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- T-A11A1-26-434EB · AED 89 · DRAFT
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta11a126434eb','2 Piece Set – T-A11A1-26-434EB','khaadi-2-piece-set-t-a11a1-26-434eb','KH-T-A11A1-26-434EB','Khaadi 2 piece set (2-Piece: kurta, pants). Article T-A11A1-26-434EB.','2 Piece Set by Khaadi.

- Article code: T-A11A1-26-434EB
- Pieces: 2-Piece (kurta, pants)
- Fabric: Blended Viscose
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),8900,NULL,8900,'Blended Viscose','DRAFT',true,false,false,'2 Piece Set – T-A11A1-26-434EB | Khaadi UAE','Khaadi 2 Piece Set (T-A11A1-26-434EB) for AED 89. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a11a1-26-434eb',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11a126434eb',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11a126434eb',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11a126434eb_i1','kh_ta11a126434eb','/images/products/khaadi/khaadi-2-piece-set-t-a11a1-26-434eb-1.webp','2 Piece Set – T-A11A1-26-434EB — Khaadi T-A11A1-26-434EB',225,338,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11a126434eb_i2','kh_ta11a126434eb','/images/products/khaadi/khaadi-2-piece-set-t-a11a1-26-434eb-2.webp','2 Piece Set – T-A11A1-26-434EB — Khaadi T-A11A1-26-434EB (view 2)',225,338,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11a126434eb_xs','kh_ta11a126434eb','KH-T-A11A1-26-434EB-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11a126434eb_s','kh_ta11a126434eb','KH-T-A11A1-26-434EB-S','S',0,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11a126434eb_m','kh_ta11a126434eb','KH-T-A11A1-26-434EB-M','M',0,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11a126434eb_l','kh_ta11a126434eb','KH-T-A11A1-26-434EB-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11a126434eb_l_init','kh_ta11a126434eb_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11a126434eb_xl','kh_ta11a126434eb','KH-T-A11A1-26-434EB-XL','XL',0,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));

-- T-A11A1-26-434EC · AED 89 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta11a126434ec','2 Piece Set – T-A11A1-26-434EC','khaadi-2-piece-set-t-a11a1-26-434ec','KH-T-A11A1-26-434EC','Khaadi 2 piece set (2-Piece: kurta, pants). Article T-A11A1-26-434EC.','2 Piece Set by Khaadi.

- Article code: T-A11A1-26-434EC
- Pieces: 2-Piece (kurta, pants)
- Fabric: Blended Viscose
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),8900,NULL,8900,'Blended Viscose','ACTIVE',true,false,false,'2 Piece Set – T-A11A1-26-434EC | Khaadi UAE','Khaadi 2 Piece Set (T-A11A1-26-434EC) for AED 89. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a11a1-26-434ec',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11a126434ec',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11a126434ec',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11a126434ec_i1','kh_ta11a126434ec','/images/products/khaadi/khaadi-2-piece-set-t-a11a1-26-434ec-1.webp','2 Piece Set – T-A11A1-26-434EC — Khaadi T-A11A1-26-434EC',602,994,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11a126434ec_i2','kh_ta11a126434ec','/images/products/khaadi/khaadi-2-piece-set-t-a11a1-26-434ec-2.webp','2 Piece Set – T-A11A1-26-434EC — Khaadi T-A11A1-26-434EC (view 2)',539,993,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11a126434ec_xs','kh_ta11a126434ec','KH-T-A11A1-26-434EC-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11a126434ec_xs_init','kh_ta11a126434ec_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11a126434ec_s','kh_ta11a126434ec','KH-T-A11A1-26-434EC-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11a126434ec_s_init','kh_ta11a126434ec_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11a126434ec_m','kh_ta11a126434ec','KH-T-A11A1-26-434EC-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11a126434ec_m_init','kh_ta11a126434ec_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11a126434ec_l','kh_ta11a126434ec','KH-T-A11A1-26-434EC-L','L',0,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11a126434ec_xl','kh_ta11a126434ec','KH-T-A11A1-26-434EC-XL','XL',0,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));

-- T-A11A1-26-434EE · AED 89 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta11a126434ee','2 Piece Set – T-A11A1-26-434EE','khaadi-2-piece-set-t-a11a1-26-434ee','KH-T-A11A1-26-434EE','Khaadi 2 piece set (2-Piece: kurta, pants). Article T-A11A1-26-434EE.','2 Piece Set by Khaadi.

- Article code: T-A11A1-26-434EE
- Pieces: 2-Piece (kurta, pants)
- Fabric: Blended Viscose
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),8900,NULL,8900,'Blended Viscose','ACTIVE',true,false,false,'2 Piece Set – T-A11A1-26-434EE | Khaadi UAE','Khaadi 2 Piece Set (T-A11A1-26-434EE) for AED 89. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a11a1-26-434ee',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11a126434ee',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11a126434ee',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11a126434ee_i1','kh_ta11a126434ee','/images/products/khaadi/khaadi-2-piece-set-t-a11a1-26-434ee-1.webp','2 Piece Set – T-A11A1-26-434EE — Khaadi T-A11A1-26-434EE',559,976,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11a126434ee_i2','kh_ta11a126434ee','/images/products/khaadi/khaadi-2-piece-set-t-a11a1-26-434ee-2.webp','2 Piece Set – T-A11A1-26-434EE — Khaadi T-A11A1-26-434EE (view 2)',686,1026,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11a126434ee_i3','kh_ta11a126434ee','/images/products/khaadi/khaadi-2-piece-set-t-a11a1-26-434ee-3.webp','2 Piece Set – T-A11A1-26-434EE — Khaadi T-A11A1-26-434EE (view 3)',560,1001,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11a126434ee_xs','kh_ta11a126434ee','KH-T-A11A1-26-434EE-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11a126434ee_s','kh_ta11a126434ee','KH-T-A11A1-26-434EE-S','S',0,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11a126434ee_m','kh_ta11a126434ee','KH-T-A11A1-26-434EE-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11a126434ee_m_init','kh_ta11a126434ee_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11a126434ee_l','kh_ta11a126434ee','KH-T-A11A1-26-434EE-L','L',0,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11a126434ee_xl','kh_ta11a126434ee','KH-T-A11A1-26-434EE-XL','XL',0,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));

-- T-A11A1-26-434EG · AED 89 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta11a126434eg','2 Piece Set – T-A11A1-26-434EG','khaadi-2-piece-set-t-a11a1-26-434eg','KH-T-A11A1-26-434EG','Khaadi 2 piece set (2-Piece: kurta, pants). Article T-A11A1-26-434EG.','2 Piece Set by Khaadi.

- Article code: T-A11A1-26-434EG
- Pieces: 2-Piece (kurta, pants)
- Fabric: Blended Viscose
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),8900,NULL,8900,'Blended Viscose','ACTIVE',true,false,false,'2 Piece Set – T-A11A1-26-434EG | Khaadi UAE','Khaadi 2 Piece Set (T-A11A1-26-434EG) for AED 89. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a11a1-26-434eg',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11a126434eg',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11a126434eg',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11a126434eg_i1','kh_ta11a126434eg','/images/products/khaadi/khaadi-2-piece-set-t-a11a1-26-434eg-1.webp','2 Piece Set – T-A11A1-26-434EG — Khaadi T-A11A1-26-434EG',540,988,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11a126434eg_i2','kh_ta11a126434eg','/images/products/khaadi/khaadi-2-piece-set-t-a11a1-26-434eg-2.webp','2 Piece Set – T-A11A1-26-434EG — Khaadi T-A11A1-26-434EG (view 2)',537,1030,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11a126434eg_xs','kh_ta11a126434eg','KH-T-A11A1-26-434EG-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11a126434eg_s','kh_ta11a126434eg','KH-T-A11A1-26-434EG-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11a126434eg_s_init','kh_ta11a126434eg_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11a126434eg_m','kh_ta11a126434eg','KH-T-A11A1-26-434EG-M','M',0,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11a126434eg_l','kh_ta11a126434eg','KH-T-A11A1-26-434EG-L','L',0,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11a126434eg_xl','kh_ta11a126434eg','KH-T-A11A1-26-434EG-XL','XL',0,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));

-- T-A11A1-26-434EH · AED 89 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta11a126434eh','2 Piece Set – T-A11A1-26-434EH','khaadi-2-piece-set-t-a11a1-26-434eh','KH-T-A11A1-26-434EH','Khaadi 2 piece set (2-Piece: kurta, pants). Article T-A11A1-26-434EH.','2 Piece Set by Khaadi.

- Article code: T-A11A1-26-434EH
- Pieces: 2-Piece (kurta, pants)
- Fabric: Blended Viscose
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),8900,NULL,8900,'Blended Viscose','ACTIVE',true,false,false,'2 Piece Set – T-A11A1-26-434EH | Khaadi UAE','Khaadi 2 Piece Set (T-A11A1-26-434EH) for AED 89. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a11a1-26-434eh',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11a126434eh',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11a126434eh',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11a126434eh_i1','kh_ta11a126434eh','/images/products/khaadi/khaadi-2-piece-set-t-a11a1-26-434eh-1.webp','2 Piece Set – T-A11A1-26-434EH — Khaadi T-A11A1-26-434EH',668,955,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11a126434eh_i2','kh_ta11a126434eh','/images/products/khaadi/khaadi-2-piece-set-t-a11a1-26-434eh-2.webp','2 Piece Set – T-A11A1-26-434EH — Khaadi T-A11A1-26-434EH (view 2)',530,1028,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11a126434eh_xs','kh_ta11a126434eh','KH-T-A11A1-26-434EH-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11a126434eh_s','kh_ta11a126434eh','KH-T-A11A1-26-434EH-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11a126434eh_s_init','kh_ta11a126434eh_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11a126434eh_m','kh_ta11a126434eh','KH-T-A11A1-26-434EH-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11a126434eh_m_init','kh_ta11a126434eh_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11a126434eh_l','kh_ta11a126434eh','KH-T-A11A1-26-434EH-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11a126434eh_l_init','kh_ta11a126434eh_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11a126434eh_xl','kh_ta11a126434eh','KH-T-A11A1-26-434EH-XL','XL',0,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));

-- T-A11G1-26-420EA · AED 89 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta11g126420ea','2 Piece Set – T-A11G1-26-420EA','khaadi-2-piece-set-t-a11g1-26-420ea','KH-T-A11G1-26-420EA','Khaadi 2 piece set (2-Piece: kurta, pants). Article T-A11G1-26-420EA.','2 Piece Set by Khaadi.

- Article code: T-A11G1-26-420EA
- Pieces: 2-Piece (kurta, pants)
- Fabric: Karandi
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),8900,NULL,8900,'Karandi','ACTIVE',true,false,false,'2 Piece Set – T-A11G1-26-420EA | Khaadi UAE','Khaadi 2 Piece Set (T-A11G1-26-420EA) for AED 89. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a11g1-26-420ea',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11g126420ea',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11g126420ea',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11g126420ea',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420ea_i1','kh_ta11g126420ea','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420ea-1.webp','2 Piece Set – T-A11G1-26-420EA — Khaadi T-A11G1-26-420EA',471,1023,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420ea_i2','kh_ta11g126420ea','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420ea-2.webp','2 Piece Set – T-A11G1-26-420EA — Khaadi T-A11G1-26-420EA (view 2)',570,1007,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420ea_i3','kh_ta11g126420ea','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420ea-3.webp','2 Piece Set – T-A11G1-26-420EA — Khaadi T-A11G1-26-420EA (view 3)',539,1024,2);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420ea_i4','kh_ta11g126420ea','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420ea-4.webp','2 Piece Set – T-A11G1-26-420EA — Khaadi T-A11G1-26-420EA (view 4)',467,1001,3);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420ea_i5','kh_ta11g126420ea','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420ea-5.webp','2 Piece Set – T-A11G1-26-420EA — Khaadi T-A11G1-26-420EA (view 5)',491,971,4);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420ea_xs','kh_ta11g126420ea','KH-T-A11G1-26-420EA-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420ea_s','kh_ta11g126420ea','KH-T-A11G1-26-420EA-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420ea_s_init','kh_ta11g126420ea_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420ea_m','kh_ta11g126420ea','KH-T-A11G1-26-420EA-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420ea_m_init','kh_ta11g126420ea_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420ea_l','kh_ta11g126420ea','KH-T-A11G1-26-420EA-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420ea_l_init','kh_ta11g126420ea_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420ea_xl','kh_ta11g126420ea','KH-T-A11G1-26-420EA-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420ea_xl_init','kh_ta11g126420ea_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- T-A11G1-26-420EB · AED 89 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta11g126420eb','2 Piece Set – T-A11G1-26-420EB','khaadi-2-piece-set-t-a11g1-26-420eb','KH-T-A11G1-26-420EB','Khaadi 2 piece set (2-Piece: kurta, pants). Article T-A11G1-26-420EB.','2 Piece Set by Khaadi.

- Article code: T-A11G1-26-420EB
- Pieces: 2-Piece (kurta, pants)
- Fabric: Karandi
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),8900,NULL,8900,'Karandi','ACTIVE',true,false,false,'2 Piece Set – T-A11G1-26-420EB | Khaadi UAE','Khaadi 2 Piece Set (T-A11G1-26-420EB) for AED 89. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a11g1-26-420eb',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11g126420eb',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11g126420eb',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11g126420eb',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420eb_i1','kh_ta11g126420eb','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420eb-1.webp','2 Piece Set – T-A11G1-26-420EB — Khaadi T-A11G1-26-420EB',551,989,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420eb_i2','kh_ta11g126420eb','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420eb-2.webp','2 Piece Set – T-A11G1-26-420EB — Khaadi T-A11G1-26-420EB (view 2)',569,1022,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420eb_i3','kh_ta11g126420eb','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420eb-3.webp','2 Piece Set – T-A11G1-26-420EB — Khaadi T-A11G1-26-420EB (view 3)',533,991,2);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420eb_i4','kh_ta11g126420eb','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420eb-4.webp','2 Piece Set – T-A11G1-26-420EB — Khaadi T-A11G1-26-420EB (view 4)',536,993,3);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420eb_xs','kh_ta11g126420eb','KH-T-A11G1-26-420EB-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420eb_s','kh_ta11g126420eb','KH-T-A11G1-26-420EB-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420eb_s_init','kh_ta11g126420eb_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420eb_m','kh_ta11g126420eb','KH-T-A11G1-26-420EB-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420eb_m_init','kh_ta11g126420eb_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420eb_l','kh_ta11g126420eb','KH-T-A11G1-26-420EB-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420eb_l_init','kh_ta11g126420eb_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420eb_xl','kh_ta11g126420eb','KH-T-A11G1-26-420EB-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420eb_xl_init','kh_ta11g126420eb_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- T-A11G1-26-420ED · AED 89 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta11g126420ed','2 Piece Set – T-A11G1-26-420ED','khaadi-2-piece-set-t-a11g1-26-420ed','KH-T-A11G1-26-420ED','Khaadi 2 piece set (2-Piece: kurta, pants). Article T-A11G1-26-420ED.','2 Piece Set by Khaadi.

- Article code: T-A11G1-26-420ED
- Pieces: 2-Piece (kurta, pants)
- Fabric: Karandi
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),8900,NULL,8900,'Karandi','ACTIVE',true,false,false,'2 Piece Set – T-A11G1-26-420ED | Khaadi UAE','Khaadi 2 Piece Set (T-A11G1-26-420ED) for AED 89. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a11g1-26-420ed',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11g126420ed',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11g126420ed',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11g126420ed',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420ed_i1','kh_ta11g126420ed','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420ed-1.webp','2 Piece Set – T-A11G1-26-420ED — Khaadi T-A11G1-26-420ED',499,997,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420ed_i2','kh_ta11g126420ed','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420ed-2.webp','2 Piece Set – T-A11G1-26-420ED — Khaadi T-A11G1-26-420ED (view 2)',527,980,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420ed_i3','kh_ta11g126420ed','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420ed-3.webp','2 Piece Set – T-A11G1-26-420ED — Khaadi T-A11G1-26-420ED (view 3)',567,1028,2);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420ed_i4','kh_ta11g126420ed','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420ed-4.webp','2 Piece Set – T-A11G1-26-420ED — Khaadi T-A11G1-26-420ED (view 4)',559,1027,3);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420ed_i5','kh_ta11g126420ed','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420ed-5.webp','2 Piece Set – T-A11G1-26-420ED — Khaadi T-A11G1-26-420ED (view 5)',540,980,4);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420ed_i6','kh_ta11g126420ed','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420ed-6.webp','2 Piece Set – T-A11G1-26-420ED — Khaadi T-A11G1-26-420ED (view 6)',526,1018,5);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420ed_xs','kh_ta11g126420ed','KH-T-A11G1-26-420ED-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420ed_xs_init','kh_ta11g126420ed_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420ed_s','kh_ta11g126420ed','KH-T-A11G1-26-420ED-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420ed_s_init','kh_ta11g126420ed_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420ed_m','kh_ta11g126420ed','KH-T-A11G1-26-420ED-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420ed_m_init','kh_ta11g126420ed_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420ed_l','kh_ta11g126420ed','KH-T-A11G1-26-420ED-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420ed_l_init','kh_ta11g126420ed_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420ed_xl','kh_ta11g126420ed','KH-T-A11G1-26-420ED-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420ed_xl_init','kh_ta11g126420ed_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- T-A11G1-26-420EH · AED 89 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta11g126420eh','2 Piece Set – T-A11G1-26-420EH','khaadi-2-piece-set-t-a11g1-26-420eh','KH-T-A11G1-26-420EH','Khaadi 2 piece set (2-Piece: kurta, pants). Article T-A11G1-26-420EH.','2 Piece Set by Khaadi.

- Article code: T-A11G1-26-420EH
- Pieces: 2-Piece (kurta, pants)
- Fabric: Karandi
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),8900,NULL,8900,'Karandi','ACTIVE',true,false,false,'2 Piece Set – T-A11G1-26-420EH | Khaadi UAE','Khaadi 2 Piece Set (T-A11G1-26-420EH) for AED 89. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a11g1-26-420eh',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11g126420eh',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11g126420eh',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11g126420eh',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420eh_i1','kh_ta11g126420eh','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420eh-1.webp','2 Piece Set – T-A11G1-26-420EH — Khaadi T-A11G1-26-420EH',558,999,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420eh_i2','kh_ta11g126420eh','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420eh-2.webp','2 Piece Set – T-A11G1-26-420EH — Khaadi T-A11G1-26-420EH (view 2)',453,1034,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420eh_i3','kh_ta11g126420eh','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420eh-3.webp','2 Piece Set – T-A11G1-26-420EH — Khaadi T-A11G1-26-420EH (view 3)',551,981,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420eh_xs','kh_ta11g126420eh','KH-T-A11G1-26-420EH-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420eh_s','kh_ta11g126420eh','KH-T-A11G1-26-420EH-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420eh_s_init','kh_ta11g126420eh_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420eh_m','kh_ta11g126420eh','KH-T-A11G1-26-420EH-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420eh_m_init','kh_ta11g126420eh_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420eh_l','kh_ta11g126420eh','KH-T-A11G1-26-420EH-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420eh_l_init','kh_ta11g126420eh_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420eh_xl','kh_ta11g126420eh','KH-T-A11G1-26-420EH-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420eh_xl_init','kh_ta11g126420eh_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- T-A11G1-26-420EI · AED 89 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta11g126420ei','2 Piece Set – T-A11G1-26-420EI','khaadi-2-piece-set-t-a11g1-26-420ei','KH-T-A11G1-26-420EI','Khaadi 2 piece set (2-Piece: kurta, pants). Article T-A11G1-26-420EI.','2 Piece Set by Khaadi.

- Article code: T-A11G1-26-420EI
- Pieces: 2-Piece (kurta, pants)
- Fabric: Karandi
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),8900,NULL,8900,'Karandi','ACTIVE',true,false,false,'2 Piece Set – T-A11G1-26-420EI | Khaadi UAE','Khaadi 2 Piece Set (T-A11G1-26-420EI) for AED 89. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a11g1-26-420ei',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11g126420ei',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11g126420ei',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11g126420ei',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420ei_i1','kh_ta11g126420ei','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420ei-1.webp','2 Piece Set – T-A11G1-26-420EI — Khaadi T-A11G1-26-420EI',554,990,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420ei_i2','kh_ta11g126420ei','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420ei-2.webp','2 Piece Set – T-A11G1-26-420EI — Khaadi T-A11G1-26-420EI (view 2)',566,991,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420ei_i3','kh_ta11g126420ei','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420ei-3.webp','2 Piece Set – T-A11G1-26-420EI — Khaadi T-A11G1-26-420EI (view 3)',569,1017,2);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420ei_i4','kh_ta11g126420ei','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420ei-4.webp','2 Piece Set – T-A11G1-26-420EI — Khaadi T-A11G1-26-420EI (view 4)',537,1019,3);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420ei_i5','kh_ta11g126420ei','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420ei-5.webp','2 Piece Set – T-A11G1-26-420EI — Khaadi T-A11G1-26-420EI (view 5)',522,971,4);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420ei_xs','kh_ta11g126420ei','KH-T-A11G1-26-420EI-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420ei_xs_init','kh_ta11g126420ei_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420ei_s','kh_ta11g126420ei','KH-T-A11G1-26-420EI-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420ei_s_init','kh_ta11g126420ei_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420ei_m','kh_ta11g126420ei','KH-T-A11G1-26-420EI-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420ei_m_init','kh_ta11g126420ei_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420ei_l','kh_ta11g126420ei','KH-T-A11G1-26-420EI-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420ei_l_init','kh_ta11g126420ei_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420ei_xl','kh_ta11g126420ei','KH-T-A11G1-26-420EI-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420ei_xl_init','kh_ta11g126420ei_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- T-A11G1-26-420EJ · AED 79 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta11g126420ej','2 Piece Set – T-A11G1-26-420EJ','khaadi-2-piece-set-t-a11g1-26-420ej','KH-T-A11G1-26-420EJ','Khaadi 2 piece set (2-Piece: kurta, pants). Article T-A11G1-26-420EJ.','2 Piece Set by Khaadi.

- Article code: T-A11G1-26-420EJ
- Pieces: 2-Piece (kurta, pants)
- Fabric: Karandi
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),7900,NULL,7900,'Karandi','ACTIVE',true,false,false,'2 Piece Set – T-A11G1-26-420EJ | Khaadi UAE','Khaadi 2 Piece Set (T-A11G1-26-420EJ) for AED 79. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a11g1-26-420ej',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11g126420ej',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11g126420ej',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11g126420ej',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420ej_i1','kh_ta11g126420ej','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420ej-1.webp','2 Piece Set – T-A11G1-26-420EJ — Khaadi T-A11G1-26-420EJ',537,1007,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420ej_i2','kh_ta11g126420ej','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420ej-2.webp','2 Piece Set – T-A11G1-26-420EJ — Khaadi T-A11G1-26-420EJ (view 2)',609,1006,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420ej_i3','kh_ta11g126420ej','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420ej-3.webp','2 Piece Set – T-A11G1-26-420EJ — Khaadi T-A11G1-26-420EJ (view 3)',536,986,2);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420ej_i4','kh_ta11g126420ej','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420ej-4.webp','2 Piece Set – T-A11G1-26-420EJ — Khaadi T-A11G1-26-420EJ (view 4)',604,1022,3);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420ej_xs','kh_ta11g126420ej','KH-T-A11G1-26-420EJ-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420ej_xs_init','kh_ta11g126420ej_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420ej_s','kh_ta11g126420ej','KH-T-A11G1-26-420EJ-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420ej_s_init','kh_ta11g126420ej_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420ej_m','kh_ta11g126420ej','KH-T-A11G1-26-420EJ-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420ej_m_init','kh_ta11g126420ej_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420ej_l','kh_ta11g126420ej','KH-T-A11G1-26-420EJ-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420ej_l_init','kh_ta11g126420ej_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420ej_xl','kh_ta11g126420ej','KH-T-A11G1-26-420EJ-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420ej_xl_init','kh_ta11g126420ej_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- T-A11G1-26-420EK · AED 89 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta11g126420ek','2 Piece Set – T-A11G1-26-420EK','khaadi-2-piece-set-t-a11g1-26-420ek','KH-T-A11G1-26-420EK','Khaadi 2 piece set (2-Piece: kurta, pants). Article T-A11G1-26-420EK.','2 Piece Set by Khaadi.

- Article code: T-A11G1-26-420EK
- Pieces: 2-Piece (kurta, pants)
- Fabric: Karandi
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),8900,NULL,8900,'Karandi','ACTIVE',true,false,false,'2 Piece Set – T-A11G1-26-420EK | Khaadi UAE','Khaadi 2 Piece Set (T-A11G1-26-420EK) for AED 89. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a11g1-26-420ek',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11g126420ek',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11g126420ek',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11g126420ek',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420ek_i1','kh_ta11g126420ek','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420ek-1.webp','2 Piece Set – T-A11G1-26-420EK — Khaadi T-A11G1-26-420EK',550,895,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420ek_i2','kh_ta11g126420ek','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420ek-2.webp','2 Piece Set – T-A11G1-26-420EK — Khaadi T-A11G1-26-420EK (view 2)',544,1003,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420ek_i3','kh_ta11g126420ek','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420ek-3.webp','2 Piece Set – T-A11G1-26-420EK — Khaadi T-A11G1-26-420EK (view 3)',555,988,2);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420ek_i4','kh_ta11g126420ek','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420ek-4.webp','2 Piece Set – T-A11G1-26-420EK — Khaadi T-A11G1-26-420EK (view 4)',485,997,3);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420ek_xs','kh_ta11g126420ek','KH-T-A11G1-26-420EK-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420ek_s','kh_ta11g126420ek','KH-T-A11G1-26-420EK-S','S',0,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420ek_m','kh_ta11g126420ek','KH-T-A11G1-26-420EK-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420ek_m_init','kh_ta11g126420ek_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420ek_l','kh_ta11g126420ek','KH-T-A11G1-26-420EK-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420ek_l_init','kh_ta11g126420ek_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420ek_xl','kh_ta11g126420ek','KH-T-A11G1-26-420EK-XL','XL',0,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));

-- T-A11G1-26-420EL · AED 89 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta11g126420el','2 Piece Set – T-A11G1-26-420EL','khaadi-2-piece-set-t-a11g1-26-420el','KH-T-A11G1-26-420EL','Khaadi 2 piece set (2-Piece: kurta, pants). Article T-A11G1-26-420EL.','2 Piece Set by Khaadi.

- Article code: T-A11G1-26-420EL
- Pieces: 2-Piece (kurta, pants)
- Fabric: Karandi
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),8900,NULL,8900,'Karandi','ACTIVE',true,false,false,'2 Piece Set – T-A11G1-26-420EL | Khaadi UAE','Khaadi 2 Piece Set (T-A11G1-26-420EL) for AED 89. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a11g1-26-420el',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11g126420el',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11g126420el',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11g126420el',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420el_i1','kh_ta11g126420el','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420el-1.webp','2 Piece Set – T-A11G1-26-420EL — Khaadi T-A11G1-26-420EL',539,998,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420el_i2','kh_ta11g126420el','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420el-2.webp','2 Piece Set – T-A11G1-26-420EL — Khaadi T-A11G1-26-420EL (view 2)',543,1017,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420el_i3','kh_ta11g126420el','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420el-3.webp','2 Piece Set – T-A11G1-26-420EL — Khaadi T-A11G1-26-420EL (view 3)',584,966,2);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420el_i4','kh_ta11g126420el','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420el-4.webp','2 Piece Set – T-A11G1-26-420EL — Khaadi T-A11G1-26-420EL (view 4)',542,998,3);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11g126420el_i5','kh_ta11g126420el','/images/products/khaadi/khaadi-2-piece-set-t-a11g1-26-420el-5.webp','2 Piece Set – T-A11G1-26-420EL — Khaadi T-A11G1-26-420EL (view 5)',474,1017,4);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420el_xs','kh_ta11g126420el','KH-T-A11G1-26-420EL-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420el_xs_init','kh_ta11g126420el_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420el_s','kh_ta11g126420el','KH-T-A11G1-26-420EL-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420el_s_init','kh_ta11g126420el_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420el_m','kh_ta11g126420el','KH-T-A11G1-26-420EL-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420el_m_init','kh_ta11g126420el_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420el_l','kh_ta11g126420el','KH-T-A11G1-26-420EL-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420el_l_init','kh_ta11g126420el_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11g126420el_xl','kh_ta11g126420el','KH-T-A11G1-26-420EL-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11g126420el_xl_init','kh_ta11g126420el_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- T-A11H1-26-422EC · AED 89 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta11h126422ec','Floral 2 Piece Set – T-A11H1-26-422EC','khaadi-floral-2-piece-set-t-a11h1-26-422ec','KH-T-A11H1-26-422EC','Khaadi floral 2 piece set (2-Piece: kurta, pants). Article T-A11H1-26-422EC.','Floral 2 Piece Set by Khaadi.

- Article code: T-A11H1-26-422EC
- Pieces: 2-Piece (kurta, pants)
- Fabric: Heavy Textured Cotton
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),8900,NULL,8900,'Heavy Textured Cotton','ACTIVE',true,false,false,'Floral 2 Piece Set – T-A11H1-26-422EC | Khaadi UAE','Khaadi Floral 2 Piece Set (T-A11H1-26-422EC) for AED 89. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a11h1-26-422ec',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11h126422ec',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11h126422ec',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11h126422ec',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126422ec_i1','kh_ta11h126422ec','/images/products/khaadi/khaadi-floral-2-piece-set-t-a11h1-26-422ec-1.webp','Floral 2 Piece Set – T-A11H1-26-422EC — Khaadi T-A11H1-26-422EC',603,969,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126422ec_i2','kh_ta11h126422ec','/images/products/khaadi/khaadi-floral-2-piece-set-t-a11h1-26-422ec-2.webp','Floral 2 Piece Set – T-A11H1-26-422EC — Khaadi T-A11H1-26-422EC (view 2)',568,971,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126422ec_i3','kh_ta11h126422ec','/images/products/khaadi/khaadi-floral-2-piece-set-t-a11h1-26-422ec-3.webp','Floral 2 Piece Set – T-A11H1-26-422EC — Khaadi T-A11H1-26-422EC (view 3)',546,1013,2);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126422ec_i4','kh_ta11h126422ec','/images/products/khaadi/khaadi-floral-2-piece-set-t-a11h1-26-422ec-4.webp','Floral 2 Piece Set – T-A11H1-26-422EC — Khaadi T-A11H1-26-422EC (view 4)',620,1013,3);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126422ec_i5','kh_ta11h126422ec','/images/products/khaadi/khaadi-floral-2-piece-set-t-a11h1-26-422ec-5.webp','Floral 2 Piece Set – T-A11H1-26-422EC — Khaadi T-A11H1-26-422EC (view 5)',535,989,4);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126422ec_xs','kh_ta11h126422ec','KH-T-A11H1-26-422EC-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126422ec_s','kh_ta11h126422ec','KH-T-A11H1-26-422EC-S','S',0,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126422ec_m','kh_ta11h126422ec','KH-T-A11H1-26-422EC-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126422ec_m_init','kh_ta11h126422ec_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126422ec_l','kh_ta11h126422ec','KH-T-A11H1-26-422EC-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126422ec_l_init','kh_ta11h126422ec_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126422ec_xl','kh_ta11h126422ec','KH-T-A11H1-26-422EC-XL','XL',0,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));

-- T-A11H1-26-422ED · AED 89 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta11h126422ed','Floral 2 Piece Set – T-A11H1-26-422ED','khaadi-floral-2-piece-set-t-a11h1-26-422ed','KH-T-A11H1-26-422ED','Khaadi floral 2 piece set (2-Piece: kurta, pants). Article T-A11H1-26-422ED.','Floral 2 Piece Set by Khaadi.

- Article code: T-A11H1-26-422ED
- Pieces: 2-Piece (kurta, pants)
- Fabric: Heavy Textured Cotton
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),8900,NULL,8900,'Heavy Textured Cotton','ACTIVE',true,false,false,'Floral 2 Piece Set – T-A11H1-26-422ED | Khaadi UAE','Khaadi Floral 2 Piece Set (T-A11H1-26-422ED) for AED 89. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a11h1-26-422ed',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11h126422ed',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11h126422ed',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11h126422ed',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126422ed_i1','kh_ta11h126422ed','/images/products/khaadi/khaadi-floral-2-piece-set-t-a11h1-26-422ed-1.webp','Floral 2 Piece Set – T-A11H1-26-422ED — Khaadi T-A11H1-26-422ED',571,978,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126422ed_i2','kh_ta11h126422ed','/images/products/khaadi/khaadi-floral-2-piece-set-t-a11h1-26-422ed-2.webp','Floral 2 Piece Set – T-A11H1-26-422ED — Khaadi T-A11H1-26-422ED (view 2)',537,996,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126422ed_i3','kh_ta11h126422ed','/images/products/khaadi/khaadi-floral-2-piece-set-t-a11h1-26-422ed-3.webp','Floral 2 Piece Set – T-A11H1-26-422ED — Khaadi T-A11H1-26-422ED (view 3)',563,1013,2);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126422ed_i4','kh_ta11h126422ed','/images/products/khaadi/khaadi-floral-2-piece-set-t-a11h1-26-422ed-4.webp','Floral 2 Piece Set – T-A11H1-26-422ED — Khaadi T-A11H1-26-422ED (view 4)',519,1001,3);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126422ed_i5','kh_ta11h126422ed','/images/products/khaadi/khaadi-floral-2-piece-set-t-a11h1-26-422ed-5.webp','Floral 2 Piece Set – T-A11H1-26-422ED — Khaadi T-A11H1-26-422ED (view 5)',586,995,4);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126422ed_xs','kh_ta11h126422ed','KH-T-A11H1-26-422ED-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126422ed_s','kh_ta11h126422ed','KH-T-A11H1-26-422ED-S','S',0,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126422ed_m','kh_ta11h126422ed','KH-T-A11H1-26-422ED-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126422ed_m_init','kh_ta11h126422ed_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126422ed_l','kh_ta11h126422ed','KH-T-A11H1-26-422ED-L','L',0,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126422ed_xl','kh_ta11h126422ed','KH-T-A11H1-26-422ED-XL','XL',0,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));

-- T-A11H1-26-422EH · AED 89 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta11h126422eh','Floral 2 Piece Set – T-A11H1-26-422EH','khaadi-floral-2-piece-set-t-a11h1-26-422eh','KH-T-A11H1-26-422EH','Khaadi floral 2 piece set (2-Piece: kurta, pants). Article T-A11H1-26-422EH.','Floral 2 Piece Set by Khaadi.

- Article code: T-A11H1-26-422EH
- Pieces: 2-Piece (kurta, pants)
- Fabric: Heavy Textured Cotton
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),8900,NULL,8900,'Heavy Textured Cotton','ACTIVE',true,false,false,'Floral 2 Piece Set – T-A11H1-26-422EH | Khaadi UAE','Khaadi Floral 2 Piece Set (T-A11H1-26-422EH) for AED 89. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a11h1-26-422eh',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11h126422eh',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11h126422eh',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11h126422eh',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126422eh_i1','kh_ta11h126422eh','/images/products/khaadi/khaadi-floral-2-piece-set-t-a11h1-26-422eh-1.webp','Floral 2 Piece Set – T-A11H1-26-422EH — Khaadi T-A11H1-26-422EH',573,974,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126422eh_i2','kh_ta11h126422eh','/images/products/khaadi/khaadi-floral-2-piece-set-t-a11h1-26-422eh-2.webp','Floral 2 Piece Set – T-A11H1-26-422EH — Khaadi T-A11H1-26-422EH (view 2)',535,1010,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126422eh_i3','kh_ta11h126422eh','/images/products/khaadi/khaadi-floral-2-piece-set-t-a11h1-26-422eh-3.webp','Floral 2 Piece Set – T-A11H1-26-422EH — Khaadi T-A11H1-26-422EH (view 3)',533,965,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126422eh_xs','kh_ta11h126422eh','KH-T-A11H1-26-422EH-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126422eh_xs_init','kh_ta11h126422eh_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126422eh_s','kh_ta11h126422eh','KH-T-A11H1-26-422EH-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126422eh_s_init','kh_ta11h126422eh_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126422eh_m','kh_ta11h126422eh','KH-T-A11H1-26-422EH-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126422eh_m_init','kh_ta11h126422eh_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126422eh_l','kh_ta11h126422eh','KH-T-A11H1-26-422EH-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126422eh_l_init','kh_ta11h126422eh_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126422eh_xl','kh_ta11h126422eh','KH-T-A11H1-26-422EH-XL','XL',0,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));

-- T-A11H1-26-422EJ · AED 89 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta11h126422ej','Long 2 Piece Set – T-A11H1-26-422EJ','khaadi-long-2-piece-set-t-a11h1-26-422ej','KH-T-A11H1-26-422EJ','Khaadi long 2 piece set (2-Piece: kurta, pants). Article T-A11H1-26-422EJ.','Long 2 Piece Set by Khaadi.

- Article code: T-A11H1-26-422EJ
- Pieces: 2-Piece (kurta, pants)
- Fabric: Heavy Textured Cotton
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),8900,NULL,8900,'Heavy Textured Cotton','ACTIVE',true,false,false,'Long 2 Piece Set – T-A11H1-26-422EJ | Khaadi UAE','Khaadi Long 2 Piece Set (T-A11H1-26-422EJ) for AED 89. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a11h1-26-422ej',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11h126422ej',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11h126422ej',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11h126422ej',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126422ej_i1','kh_ta11h126422ej','/images/products/khaadi/khaadi-long-2-piece-set-t-a11h1-26-422ej-1.webp','Long 2 Piece Set – T-A11H1-26-422EJ — Khaadi T-A11H1-26-422EJ',549,1023,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126422ej_i2','kh_ta11h126422ej','/images/products/khaadi/khaadi-long-2-piece-set-t-a11h1-26-422ej-2.webp','Long 2 Piece Set – T-A11H1-26-422EJ — Khaadi T-A11H1-26-422EJ (view 2)',499,989,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126422ej_i3','kh_ta11h126422ej','/images/products/khaadi/khaadi-long-2-piece-set-t-a11h1-26-422ej-3.webp','Long 2 Piece Set – T-A11H1-26-422EJ — Khaadi T-A11H1-26-422EJ (view 3)',563,961,2);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126422ej_i4','kh_ta11h126422ej','/images/products/khaadi/khaadi-long-2-piece-set-t-a11h1-26-422ej-4.webp','Long 2 Piece Set – T-A11H1-26-422EJ — Khaadi T-A11H1-26-422EJ (view 4)',552,1032,3);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126422ej_xs','kh_ta11h126422ej','KH-T-A11H1-26-422EJ-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126422ej_xs_init','kh_ta11h126422ej_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126422ej_s','kh_ta11h126422ej','KH-T-A11H1-26-422EJ-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126422ej_s_init','kh_ta11h126422ej_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126422ej_m','kh_ta11h126422ej','KH-T-A11H1-26-422EJ-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126422ej_m_init','kh_ta11h126422ej_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126422ej_l','kh_ta11h126422ej','KH-T-A11H1-26-422EJ-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126422ej_l_init','kh_ta11h126422ej_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126422ej_xl','kh_ta11h126422ej','KH-T-A11H1-26-422EJ-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126422ej_xl_init','kh_ta11h126422ej_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- T-A11H1-26-423EA · AED 89 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta11h126423ea','2 Piece Set – T-A11H1-26-423EA','khaadi-2-piece-set-t-a11h1-26-423ea','KH-T-A11H1-26-423EA','Khaadi 2 piece set (2-Piece: kurta, pants). Article T-A11H1-26-423EA.','2 Piece Set by Khaadi.

- Article code: T-A11H1-26-423EA
- Pieces: 2-Piece (kurta, pants)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),8900,NULL,8900,'Khaddar','ACTIVE',true,false,false,'2 Piece Set – T-A11H1-26-423EA | Khaadi UAE','Khaadi 2 Piece Set (T-A11H1-26-423EA) for AED 89. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a11h1-26-423ea',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11h126423ea',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11h126423ea',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11h126423ea',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126423ea_i1','kh_ta11h126423ea','/images/products/khaadi/khaadi-2-piece-set-t-a11h1-26-423ea-1.webp','2 Piece Set – T-A11H1-26-423EA — Khaadi T-A11H1-26-423EA',568,1021,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126423ea_i2','kh_ta11h126423ea','/images/products/khaadi/khaadi-2-piece-set-t-a11h1-26-423ea-2.webp','2 Piece Set – T-A11H1-26-423EA — Khaadi T-A11H1-26-423EA (view 2)',531,1037,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126423ea_i3','kh_ta11h126423ea','/images/products/khaadi/khaadi-2-piece-set-t-a11h1-26-423ea-3.webp','2 Piece Set – T-A11H1-26-423EA — Khaadi T-A11H1-26-423EA (view 3)',499,992,2);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126423ea_i4','kh_ta11h126423ea','/images/products/khaadi/khaadi-2-piece-set-t-a11h1-26-423ea-4.webp','2 Piece Set – T-A11H1-26-423EA — Khaadi T-A11H1-26-423EA (view 4)',477,1009,3);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126423ea_xs','kh_ta11h126423ea','KH-T-A11H1-26-423EA-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126423ea_xs_init','kh_ta11h126423ea_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126423ea_s','kh_ta11h126423ea','KH-T-A11H1-26-423EA-S','S',0,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126423ea_m','kh_ta11h126423ea','KH-T-A11H1-26-423EA-M','M',0,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126423ea_l','kh_ta11h126423ea','KH-T-A11H1-26-423EA-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126423ea_l_init','kh_ta11h126423ea_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126423ea_xl','kh_ta11h126423ea','KH-T-A11H1-26-423EA-XL','XL',0,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));

-- T-A11H1-26-423EB · AED 99 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta11h126423eb','2 Piece Sets – T-A11H1-26-423EB','khaadi-2-piece-sets-t-a11h1-26-423eb','KH-T-A11H1-26-423EB','Khaadi 2 piece sets (2-Piece: kurta, pants). Article T-A11H1-26-423EB.','2 Piece Sets by Khaadi.

- Article code: T-A11H1-26-423EB
- Pieces: 2-Piece (kurta, pants)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),9900,NULL,9900,'Khaddar','ACTIVE',true,false,false,'2 Piece Sets – T-A11H1-26-423EB | Khaadi UAE','Khaadi 2 Piece Sets (T-A11H1-26-423EB) for AED 99. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a11h1-26-423eb',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11h126423eb',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11h126423eb',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11h126423eb',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126423eb_i1','kh_ta11h126423eb','/images/products/khaadi/khaadi-2-piece-sets-t-a11h1-26-423eb-1.webp','2 Piece Sets – T-A11H1-26-423EB — Khaadi T-A11H1-26-423EB',527,1024,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126423eb_i2','kh_ta11h126423eb','/images/products/khaadi/khaadi-2-piece-sets-t-a11h1-26-423eb-2.webp','2 Piece Sets – T-A11H1-26-423EB — Khaadi T-A11H1-26-423EB (view 2)',556,965,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126423eb_i3','kh_ta11h126423eb','/images/products/khaadi/khaadi-2-piece-sets-t-a11h1-26-423eb-3.webp','2 Piece Sets – T-A11H1-26-423EB — Khaadi T-A11H1-26-423EB (view 3)',529,990,2);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126423eb_i4','kh_ta11h126423eb','/images/products/khaadi/khaadi-2-piece-sets-t-a11h1-26-423eb-4.webp','2 Piece Sets – T-A11H1-26-423EB — Khaadi T-A11H1-26-423EB (view 4)',478,952,3);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126423eb_i5','kh_ta11h126423eb','/images/products/khaadi/khaadi-2-piece-sets-t-a11h1-26-423eb-5.webp','2 Piece Sets – T-A11H1-26-423EB — Khaadi T-A11H1-26-423EB (view 5)',588,992,4);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126423eb_i6','kh_ta11h126423eb','/images/products/khaadi/khaadi-2-piece-sets-t-a11h1-26-423eb-6.webp','2 Piece Sets – T-A11H1-26-423EB — Khaadi T-A11H1-26-423EB (view 6)',489,1001,5);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126423eb_xs','kh_ta11h126423eb','KH-T-A11H1-26-423EB-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126423eb_xs_init','kh_ta11h126423eb_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126423eb_s','kh_ta11h126423eb','KH-T-A11H1-26-423EB-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126423eb_s_init','kh_ta11h126423eb_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126423eb_m','kh_ta11h126423eb','KH-T-A11H1-26-423EB-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126423eb_m_init','kh_ta11h126423eb_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126423eb_l','kh_ta11h126423eb','KH-T-A11H1-26-423EB-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126423eb_l_init','kh_ta11h126423eb_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126423eb_xl','kh_ta11h126423eb','KH-T-A11H1-26-423EB-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126423eb_xl_init','kh_ta11h126423eb_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- T-A11H1-26-423EE · AED 99 · ACTIVE
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta11h126423ee','Floral 2 Piece Set – T-A11H1-26-423EE','khaadi-floral-2-piece-set-t-a11h1-26-423ee','KH-T-A11H1-26-423EE','Khaadi floral 2 piece set (2-Piece: kurta, pants). Article T-A11H1-26-423EE.','Floral 2 Piece Set by Khaadi.

- Article code: T-A11H1-26-423EE
- Pieces: 2-Piece (kurta, pants)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),9900,NULL,9900,'Khaddar','ACTIVE',true,false,false,'Floral 2 Piece Set – T-A11H1-26-423EE | Khaadi UAE','Khaadi Floral 2 Piece Set (T-A11H1-26-423EE) for AED 99. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a11h1-26-423ee',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11h126423ee',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11h126423ee',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11h126423ee',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126423ee_i1','kh_ta11h126423ee','/images/products/khaadi/khaadi-floral-2-piece-set-t-a11h1-26-423ee-1.webp','Floral 2 Piece Set – T-A11H1-26-423EE — Khaadi T-A11H1-26-423EE',486,983,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126423ee_i2','kh_ta11h126423ee','/images/products/khaadi/khaadi-floral-2-piece-set-t-a11h1-26-423ee-2.webp','Floral 2 Piece Set – T-A11H1-26-423EE — Khaadi T-A11H1-26-423EE (view 2)',570,968,1);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126423ee_i3','kh_ta11h126423ee','/images/products/khaadi/khaadi-floral-2-piece-set-t-a11h1-26-423ee-3.webp','Floral 2 Piece Set – T-A11H1-26-423EE — Khaadi T-A11H1-26-423EE (view 3)',607,946,2);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126423ee_xs','kh_ta11h126423ee','KH-T-A11H1-26-423EE-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126423ee_xs_init','kh_ta11h126423ee_xs',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126423ee_s','kh_ta11h126423ee','KH-T-A11H1-26-423EE-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126423ee_s_init','kh_ta11h126423ee_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126423ee_m','kh_ta11h126423ee','KH-T-A11H1-26-423EE-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126423ee_m_init','kh_ta11h126423ee_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126423ee_l','kh_ta11h126423ee','KH-T-A11H1-26-423EE-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126423ee_l_init','kh_ta11h126423ee_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126423ee_xl','kh_ta11h126423ee','KH-T-A11H1-26-423EE-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126423ee_xl_init','kh_ta11h126423ee_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- T-A11H1-26-423EF · AED 109 · DRAFT
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta11h126423ef','Floral 2 Piece Set – T-A11H1-26-423EF','khaadi-floral-2-piece-set-t-a11h1-26-423ef','KH-T-A11H1-26-423EF','Khaadi floral 2 piece set (2-Piece: kurta, pants). Article T-A11H1-26-423EF.','Floral 2 Piece Set by Khaadi.

- Article code: T-A11H1-26-423EF
- Pieces: 2-Piece (kurta, pants)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),10900,NULL,10900,'Khaddar','DRAFT',true,false,false,'Floral 2 Piece Set – T-A11H1-26-423EF | Khaadi UAE','Khaadi Floral 2 Piece Set (T-A11H1-26-423EF) for AED 109. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a11h1-26-423ef',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11h126423ef',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11h126423ef',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11h126423ef',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126423ef_i1','kh_ta11h126423ef','/images/products/khaadi/khaadi-floral-2-piece-set-t-a11h1-26-423ef-1.webp','Floral 2 Piece Set – T-A11H1-26-423EF — Khaadi T-A11H1-26-423EF',225,338,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126423ef_i2','kh_ta11h126423ef','/images/products/khaadi/khaadi-floral-2-piece-set-t-a11h1-26-423ef-2.webp','Floral 2 Piece Set – T-A11H1-26-423EF — Khaadi T-A11H1-26-423EF (view 2)',225,338,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126423ef_xs','kh_ta11h126423ef','KH-T-A11H1-26-423EF-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126423ef_s','kh_ta11h126423ef','KH-T-A11H1-26-423EF-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126423ef_s_init','kh_ta11h126423ef_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126423ef_m','kh_ta11h126423ef','KH-T-A11H1-26-423EF-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126423ef_m_init','kh_ta11h126423ef_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126423ef_l','kh_ta11h126423ef','KH-T-A11H1-26-423EF-L','L',0,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126423ef_xl','kh_ta11h126423ef','KH-T-A11H1-26-423EF-XL','XL',0,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));

-- T-A11H1-26-423EH · AED 89 · DRAFT
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta11h126423eh','2 Piece Set – T-A11H1-26-423EH','khaadi-2-piece-set-t-a11h1-26-423eh','KH-T-A11H1-26-423EH','Khaadi 2 piece set (2-Piece: kurta, pants). Article T-A11H1-26-423EH.','2 Piece Set by Khaadi.

- Article code: T-A11H1-26-423EH
- Pieces: 2-Piece (kurta, pants)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),8900,NULL,8900,'Khaddar','DRAFT',true,false,false,'2 Piece Set – T-A11H1-26-423EH | Khaadi UAE','Khaadi 2 Piece Set (T-A11H1-26-423EH) for AED 89. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a11h1-26-423eh',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11h126423eh',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11h126423eh',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11h126423eh',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126423eh_i1','kh_ta11h126423eh','/images/products/khaadi/khaadi-2-piece-set-t-a11h1-26-423eh-1.webp','2 Piece Set – T-A11H1-26-423EH — Khaadi T-A11H1-26-423EH',225,338,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126423eh_i2','kh_ta11h126423eh','/images/products/khaadi/khaadi-2-piece-set-t-a11h1-26-423eh-2.webp','2 Piece Set – T-A11H1-26-423EH — Khaadi T-A11H1-26-423EH (view 2)',225,338,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126423eh_xs','kh_ta11h126423eh','KH-T-A11H1-26-423EH-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126423eh_s','kh_ta11h126423eh','KH-T-A11H1-26-423EH-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126423eh_s_init','kh_ta11h126423eh_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126423eh_m','kh_ta11h126423eh','KH-T-A11H1-26-423EH-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126423eh_m_init','kh_ta11h126423eh_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126423eh_l','kh_ta11h126423eh','KH-T-A11H1-26-423EH-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126423eh_l_init','kh_ta11h126423eh_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126423eh_xl','kh_ta11h126423eh','KH-T-A11H1-26-423EH-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126423eh_xl_init','kh_ta11h126423eh_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');

-- T-A11H1-26-423EJ · AED 89 · DRAFT
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`material`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`) SELECT 'kh_ta11h126423ej','2 Piece Set – T-A11H1-26-423EJ','khaadi-2-piece-set-t-a11h1-26-423ej','KH-T-A11H1-26-423EJ','Khaadi 2 piece set (2-Piece: kurta, pants). Article T-A11H1-26-423EJ.','2 Piece Set by Khaadi.

- Article code: T-A11H1-26-423EJ
- Pieces: 2-Piece (kurta, pants)
- Fabric: Khaddar
- Sizes: Khaadi standard sizing (XS–XL)',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),8900,NULL,8900,'Khaddar','DRAFT',true,false,false,'2 Piece Set – T-A11H1-26-423EJ | Khaadi UAE','Khaadi 2 Piece Set (T-A11H1-26-423EJ) for AED 89. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi, khaadi uae, t-a11h1-26-423ej',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11h126423ej',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11h126423ej',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11h126423ej',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126423ej_i1','kh_ta11h126423ej','/images/products/khaadi/khaadi-2-piece-set-t-a11h1-26-423ej-1.webp','2 Piece Set – T-A11H1-26-423EJ — Khaadi T-A11H1-26-423EJ',225,338,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11h126423ej_i2','kh_ta11h126423ej','/images/products/khaadi/khaadi-2-piece-set-t-a11h1-26-423ej-2.webp','2 Piece Set – T-A11H1-26-423EJ — Khaadi T-A11H1-26-423EJ (view 2)',225,338,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126423ej_xs','kh_ta11h126423ej','KH-T-A11H1-26-423EJ-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126423ej_s','kh_ta11h126423ej','KH-T-A11H1-26-423EJ-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126423ej_s_init','kh_ta11h126423ej_s',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126423ej_m','kh_ta11h126423ej','KH-T-A11H1-26-423EJ-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126423ej_m_init','kh_ta11h126423ej_m',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126423ej_l','kh_ta11h126423ej','KH-T-A11H1-26-423EJ-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126423ej_l_init','kh_ta11h126423ej_l',1,1,'INITIAL','Khaadi winter catalogue stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11h126423ej_xl','kh_ta11h126423ej','KH-T-A11H1-26-423EJ-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11h126423ej_xl_init','kh_ta11h126423ej_xl',1,1,'INITIAL','Khaadi winter catalogue stock list');
