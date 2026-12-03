-- Beechtree: 2 PC (embroidered / printed) and 3 PC (embroidered) suits with photos, sizes and prices (AED).
-- Idempotent (INSERT IGNORE on fixed ids).

INSERT IGNORE INTO `Category` (`id`,`name`,`slug`,`description`,`parentId`,`sortOrder`,`isActive`,`showInMenu`,`createdAt`,`updatedAt`) SELECT 'cat_beechtree','Beechtree','beechtree','Beechtree 2 PC and 3 PC suits — embroidered and printed — available from MALAKAND THREADS in the UAE.',`id`,2,true,false,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM `Category` WHERE `slug`='branded-collections';

-- Mint Green 2 PC Embroidered · AED 135 · XS/S/M/L/XL
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'bt_2pc01','Mint Green 2 PC Embroidered','beechtree-mint-green-2-pc-embroidered','BT-2PC-01','Beechtree mint green 2 PC embroidered suit — shirt and trousers.','Mint Green 2 PC embroidered suit by Beechtree: shirt and trousers.

- Pieces: 2 PC (shirt and trousers)
- Work: Embroidered
- Sizes available: XS, S, M, L, XL
- Brand: Beechtree',(SELECT `id` FROM `Brand` WHERE `slug`='beechtree'),'cat_beechtree',13500,NULL,13500,'ACTIVE',true,false,false,'Mint Green 2 PC Embroidered | Beechtree','Beechtree mint green 2 PC embroidered suit for AED 135. Sizes XS, S, M, L, XL. Delivery across the UAE and worldwide from MALAKAND THREADS.','beechtree, 2 pc, embroidered, mint green',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Category` WHERE `id`='cat_beechtree');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc01',`id` FROM `Category` WHERE `slug`='beechtree' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc01');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc01',`id` FROM `Category` WHERE `slug`='branded-collections' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc01');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc01',`id` FROM `Category` WHERE `slug`='womens-dresses' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc01');
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) SELECT 'bt_2pc01_i1','bt_2pc01','/images/products/beechtree/beechtree-mint-green-2-pc-embroidered.webp','Mint Green 2 PC Embroidered — Beechtree',934,1400,0 FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc01');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc01_xs','bt_2pc01','BT-2PC-01-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc01');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc01_xs_init','bt_2pc01_xs',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc01_xs');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc01_s','bt_2pc01','BT-2PC-01-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc01');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc01_s_init','bt_2pc01_s',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc01_s');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc01_m','bt_2pc01','BT-2PC-01-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc01');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc01_m_init','bt_2pc01_m',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc01_m');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc01_l','bt_2pc01','BT-2PC-01-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc01');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc01_l_init','bt_2pc01_l',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc01_l');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc01_xl','bt_2pc01','BT-2PC-01-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc01');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc01_xl_init','bt_2pc01_xl',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc01_xl');

-- Multicolour 2 PC Printed · AED 99 · S/M/L
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'bt_2pc02','Multicolour 2 PC Printed','beechtree-multicolour-2-pc-printed','BT-2PC-02','Beechtree multicolour 2 PC printed suit — shirt and trousers.','Multicolour 2 PC printed suit by Beechtree: shirt and trousers.

- Pieces: 2 PC (shirt and trousers)
- Work: Printed
- Sizes available: S, M, L
- Brand: Beechtree',(SELECT `id` FROM `Brand` WHERE `slug`='beechtree'),'cat_beechtree',9900,NULL,9900,'ACTIVE',true,false,false,'Multicolour 2 PC Printed | Beechtree','Beechtree multicolour 2 PC printed suit for AED 99. Sizes S, M, L. Delivery across the UAE and worldwide from MALAKAND THREADS.','beechtree, 2 pc, printed, multicolour',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Category` WHERE `id`='cat_beechtree');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc02',`id` FROM `Category` WHERE `slug`='beechtree' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc02');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc02',`id` FROM `Category` WHERE `slug`='branded-collections' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc02');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc02',`id` FROM `Category` WHERE `slug`='womens-dresses' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc02');
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) SELECT 'bt_2pc02_i1','bt_2pc02','/images/products/beechtree/beechtree-multicolour-2-pc-printed.webp','Multicolour 2 PC Printed — Beechtree',934,1400,0 FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc02');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc02_s','bt_2pc02','BT-2PC-02-S','S',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc02');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc02_s_init','bt_2pc02_s',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc02_s');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc02_m','bt_2pc02','BT-2PC-02-M','M',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc02');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc02_m_init','bt_2pc02_m',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc02_m');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc02_l','bt_2pc02','BT-2PC-02-L','L',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc02');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc02_l_init','bt_2pc02_l',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc02_l');

-- Coral Pink 2 PC Embroidered · AED 160 · S/M/L/XL
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'bt_2pc03','Coral Pink 2 PC Embroidered','beechtree-coral-pink-2-pc-embroidered','BT-2PC-03','Beechtree coral pink 2 PC embroidered suit — shirt and trousers.','Coral Pink 2 PC embroidered suit by Beechtree: shirt and trousers.

- Pieces: 2 PC (shirt and trousers)
- Work: Embroidered
- Sizes available: S, M, L, XL
- Brand: Beechtree',(SELECT `id` FROM `Brand` WHERE `slug`='beechtree'),'cat_beechtree',16000,NULL,16000,'ACTIVE',true,false,false,'Coral Pink 2 PC Embroidered | Beechtree','Beechtree coral pink 2 PC embroidered suit for AED 160. Sizes S, M, L, XL. Delivery across the UAE and worldwide from MALAKAND THREADS.','beechtree, 2 pc, embroidered, coral pink',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Category` WHERE `id`='cat_beechtree');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc03',`id` FROM `Category` WHERE `slug`='beechtree' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc03');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc03',`id` FROM `Category` WHERE `slug`='branded-collections' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc03');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc03',`id` FROM `Category` WHERE `slug`='womens-dresses' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc03');
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) SELECT 'bt_2pc03_i1','bt_2pc03','/images/products/beechtree/beechtree-coral-pink-2-pc-embroidered.webp','Coral Pink 2 PC Embroidered — Beechtree',934,1400,0 FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc03');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc03_s','bt_2pc03','BT-2PC-03-S','S',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc03');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc03_s_init','bt_2pc03_s',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc03_s');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc03_m','bt_2pc03','BT-2PC-03-M','M',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc03');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc03_m_init','bt_2pc03_m',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc03_m');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc03_l','bt_2pc03','BT-2PC-03-L','L',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc03');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc03_l_init','bt_2pc03_l',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc03_l');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc03_xl','bt_2pc03','BT-2PC-03-XL','XL',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc03');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc03_xl_init','bt_2pc03_xl',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc03_xl');

-- Red 2 PC Printed · AED 110 · S/M/L/XL
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'bt_2pc04','Red 2 PC Printed','beechtree-red-2-pc-printed','BT-2PC-04','Beechtree red 2 PC printed suit — shirt and trousers.','Red 2 PC printed suit by Beechtree: shirt and trousers.

- Pieces: 2 PC (shirt and trousers)
- Work: Printed
- Sizes available: S, M, L, XL
- Brand: Beechtree',(SELECT `id` FROM `Brand` WHERE `slug`='beechtree'),'cat_beechtree',11000,NULL,11000,'ACTIVE',true,false,false,'Red 2 PC Printed | Beechtree','Beechtree red 2 PC printed suit for AED 110. Sizes S, M, L, XL. Delivery across the UAE and worldwide from MALAKAND THREADS.','beechtree, 2 pc, printed, red',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Category` WHERE `id`='cat_beechtree');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc04',`id` FROM `Category` WHERE `slug`='beechtree' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc04');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc04',`id` FROM `Category` WHERE `slug`='branded-collections' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc04');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc04',`id` FROM `Category` WHERE `slug`='womens-dresses' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc04');
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) SELECT 'bt_2pc04_i1','bt_2pc04','/images/products/beechtree/beechtree-red-2-pc-printed.webp','Red 2 PC Printed — Beechtree',934,1400,0 FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc04');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc04_s','bt_2pc04','BT-2PC-04-S','S',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc04');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc04_s_init','bt_2pc04_s',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc04_s');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc04_m','bt_2pc04','BT-2PC-04-M','M',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc04');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc04_m_init','bt_2pc04_m',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc04_m');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc04_l','bt_2pc04','BT-2PC-04-L','L',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc04');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc04_l_init','bt_2pc04_l',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc04_l');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc04_xl','bt_2pc04','BT-2PC-04-XL','XL',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc04');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc04_xl_init','bt_2pc04_xl',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc04_xl');

-- Blue 2 PC Embroidered · AED 135 · S/M/XL
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'bt_2pc05','Blue 2 PC Embroidered','beechtree-blue-2-pc-embroidered','BT-2PC-05','Beechtree blue 2 PC embroidered suit — shirt and trousers.','Blue 2 PC embroidered suit by Beechtree: shirt and trousers.

- Pieces: 2 PC (shirt and trousers)
- Work: Embroidered
- Sizes available: S, M, XL
- Brand: Beechtree',(SELECT `id` FROM `Brand` WHERE `slug`='beechtree'),'cat_beechtree',13500,NULL,13500,'ACTIVE',true,false,false,'Blue 2 PC Embroidered | Beechtree','Beechtree blue 2 PC embroidered suit for AED 135. Sizes S, M, XL. Delivery across the UAE and worldwide from MALAKAND THREADS.','beechtree, 2 pc, embroidered, blue',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Category` WHERE `id`='cat_beechtree');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc05',`id` FROM `Category` WHERE `slug`='beechtree' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc05');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc05',`id` FROM `Category` WHERE `slug`='branded-collections' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc05');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc05',`id` FROM `Category` WHERE `slug`='womens-dresses' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc05');
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) SELECT 'bt_2pc05_i1','bt_2pc05','/images/products/beechtree/beechtree-blue-2-pc-embroidered.webp','Blue 2 PC Embroidered — Beechtree',934,1400,0 FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc05');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc05_s','bt_2pc05','BT-2PC-05-S','S',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc05');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc05_s_init','bt_2pc05_s',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc05_s');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc05_m','bt_2pc05','BT-2PC-05-M','M',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc05');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc05_m_init','bt_2pc05_m',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc05_m');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc05_xl','bt_2pc05','BT-2PC-05-XL','XL',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc05');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc05_xl_init','bt_2pc05_xl',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc05_xl');

-- Ivory Floral 2 PC Printed · AED 110 · S/M/L/XL
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'bt_2pc06','Ivory Floral 2 PC Printed','beechtree-ivory-floral-2-pc-printed','BT-2PC-06','Beechtree ivory floral 2 PC printed suit — shirt and trousers.','Ivory Floral 2 PC printed suit by Beechtree: shirt and trousers.

- Pieces: 2 PC (shirt and trousers)
- Work: Printed
- Sizes available: S, M, L, XL
- Brand: Beechtree',(SELECT `id` FROM `Brand` WHERE `slug`='beechtree'),'cat_beechtree',11000,NULL,11000,'ACTIVE',true,false,false,'Ivory Floral 2 PC Printed | Beechtree','Beechtree ivory floral 2 PC printed suit for AED 110. Sizes S, M, L, XL. Delivery across the UAE and worldwide from MALAKAND THREADS.','beechtree, 2 pc, printed, ivory floral',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Category` WHERE `id`='cat_beechtree');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc06',`id` FROM `Category` WHERE `slug`='beechtree' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc06');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc06',`id` FROM `Category` WHERE `slug`='branded-collections' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc06');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc06',`id` FROM `Category` WHERE `slug`='womens-dresses' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc06');
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) SELECT 'bt_2pc06_i1','bt_2pc06','/images/products/beechtree/beechtree-ivory-floral-2-pc-printed.webp','Ivory Floral 2 PC Printed — Beechtree',934,1400,0 FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc06');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc06_s','bt_2pc06','BT-2PC-06-S','S',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc06');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc06_s_init','bt_2pc06_s',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc06_s');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc06_m','bt_2pc06','BT-2PC-06-M','M',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc06');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc06_m_init','bt_2pc06_m',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc06_m');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc06_l','bt_2pc06','BT-2PC-06-L','L',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc06');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc06_l_init','bt_2pc06_l',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc06_l');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc06_xl','bt_2pc06','BT-2PC-06-XL','XL',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc06');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc06_xl_init','bt_2pc06_xl',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc06_xl');

-- Teal 2 PC Printed · AED 110 · S/M/L/XL
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'bt_2pc07','Teal 2 PC Printed','beechtree-teal-2-pc-printed','BT-2PC-07','Beechtree teal 2 PC printed suit — shirt and trousers.','Teal 2 PC printed suit by Beechtree: shirt and trousers.

- Pieces: 2 PC (shirt and trousers)
- Work: Printed
- Sizes available: S, M, L, XL
- Brand: Beechtree',(SELECT `id` FROM `Brand` WHERE `slug`='beechtree'),'cat_beechtree',11000,NULL,11000,'ACTIVE',true,false,false,'Teal 2 PC Printed | Beechtree','Beechtree teal 2 PC printed suit for AED 110. Sizes S, M, L, XL. Delivery across the UAE and worldwide from MALAKAND THREADS.','beechtree, 2 pc, printed, teal',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Category` WHERE `id`='cat_beechtree');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc07',`id` FROM `Category` WHERE `slug`='beechtree' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc07');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc07',`id` FROM `Category` WHERE `slug`='branded-collections' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc07');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc07',`id` FROM `Category` WHERE `slug`='womens-dresses' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc07');
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) SELECT 'bt_2pc07_i1','bt_2pc07','/images/products/beechtree/beechtree-teal-2-pc-printed.webp','Teal 2 PC Printed — Beechtree',934,1400,0 FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc07');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc07_s','bt_2pc07','BT-2PC-07-S','S',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc07');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc07_s_init','bt_2pc07_s',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc07_s');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc07_m','bt_2pc07','BT-2PC-07-M','M',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc07');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc07_m_init','bt_2pc07_m',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc07_m');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc07_l','bt_2pc07','BT-2PC-07-L','L',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc07');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc07_l_init','bt_2pc07_l',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc07_l');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc07_xl','bt_2pc07','BT-2PC-07-XL','XL',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc07');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc07_xl_init','bt_2pc07_xl',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc07_xl');

-- Black 2 PC Printed · AED 110 · S/M/L/XL
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'bt_2pc08','Black 2 PC Printed','beechtree-black-2-pc-printed','BT-2PC-08','Beechtree black 2 PC printed suit — shirt and trousers.','Black 2 PC printed suit by Beechtree: shirt and trousers.

- Pieces: 2 PC (shirt and trousers)
- Work: Printed
- Sizes available: S, M, L, XL
- Brand: Beechtree',(SELECT `id` FROM `Brand` WHERE `slug`='beechtree'),'cat_beechtree',11000,NULL,11000,'ACTIVE',true,false,false,'Black 2 PC Printed | Beechtree','Beechtree black 2 PC printed suit for AED 110. Sizes S, M, L, XL. Delivery across the UAE and worldwide from MALAKAND THREADS.','beechtree, 2 pc, printed, black',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Category` WHERE `id`='cat_beechtree');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc08',`id` FROM `Category` WHERE `slug`='beechtree' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc08');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc08',`id` FROM `Category` WHERE `slug`='branded-collections' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc08');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc08',`id` FROM `Category` WHERE `slug`='womens-dresses' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc08');
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) SELECT 'bt_2pc08_i1','bt_2pc08','/images/products/beechtree/beechtree-black-2-pc-printed.webp','Black 2 PC Printed — Beechtree',934,1400,0 FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc08');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc08_s','bt_2pc08','BT-2PC-08-S','S',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc08');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc08_s_init','bt_2pc08_s',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc08_s');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc08_m','bt_2pc08','BT-2PC-08-M','M',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc08');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc08_m_init','bt_2pc08_m',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc08_m');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc08_l','bt_2pc08','BT-2PC-08-L','L',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc08');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc08_l_init','bt_2pc08_l',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc08_l');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc08_xl','bt_2pc08','BT-2PC-08-XL','XL',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc08');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc08_xl_init','bt_2pc08_xl',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc08_xl');

-- Sage Green 2 PC Printed · AED 110 · S/M/L/XL
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'bt_2pc10','Sage Green 2 PC Printed','beechtree-sage-green-2-pc-printed','BT-2PC-10','Beechtree sage green 2 PC printed suit — shirt and trousers.','Sage Green 2 PC printed suit by Beechtree: shirt and trousers.

- Pieces: 2 PC (shirt and trousers)
- Work: Printed
- Sizes available: S, M, L, XL
- Brand: Beechtree',(SELECT `id` FROM `Brand` WHERE `slug`='beechtree'),'cat_beechtree',11000,NULL,11000,'ACTIVE',true,false,false,'Sage Green 2 PC Printed | Beechtree','Beechtree sage green 2 PC printed suit for AED 110. Sizes S, M, L, XL. Delivery across the UAE and worldwide from MALAKAND THREADS.','beechtree, 2 pc, printed, sage green',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Category` WHERE `id`='cat_beechtree');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc10',`id` FROM `Category` WHERE `slug`='beechtree' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc10');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc10',`id` FROM `Category` WHERE `slug`='branded-collections' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc10');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc10',`id` FROM `Category` WHERE `slug`='womens-dresses' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc10');
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) SELECT 'bt_2pc10_i1','bt_2pc10','/images/products/beechtree/beechtree-sage-green-2-pc-printed.webp','Sage Green 2 PC Printed — Beechtree',934,1400,0 FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc10');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc10_s','bt_2pc10','BT-2PC-10-S','S',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc10');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc10_s_init','bt_2pc10_s',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc10_s');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc10_m','bt_2pc10','BT-2PC-10-M','M',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc10');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc10_m_init','bt_2pc10_m',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc10_m');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc10_l','bt_2pc10','BT-2PC-10-L','L',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc10');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc10_l_init','bt_2pc10_l',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc10_l');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc10_xl','bt_2pc10','BT-2PC-10-XL','XL',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc10');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc10_xl_init','bt_2pc10_xl',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc10_xl');

-- Beige Red Floral 2 PC Printed · AED 110 · S/M/L
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'bt_2pc11','Beige Red Floral 2 PC Printed','beechtree-beige-red-floral-2-pc-printed','BT-2PC-11','Beechtree beige red floral 2 PC printed suit — shirt and trousers.','Beige Red Floral 2 PC printed suit by Beechtree: shirt and trousers.

- Pieces: 2 PC (shirt and trousers)
- Work: Printed
- Sizes available: S, M, L
- Brand: Beechtree',(SELECT `id` FROM `Brand` WHERE `slug`='beechtree'),'cat_beechtree',11000,NULL,11000,'ACTIVE',true,false,false,'Beige Red Floral 2 PC Printed | Beechtree','Beechtree beige red floral 2 PC printed suit for AED 110. Sizes S, M, L. Delivery across the UAE and worldwide from MALAKAND THREADS.','beechtree, 2 pc, printed, beige red floral',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Category` WHERE `id`='cat_beechtree');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc11',`id` FROM `Category` WHERE `slug`='beechtree' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc11');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc11',`id` FROM `Category` WHERE `slug`='branded-collections' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc11');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc11',`id` FROM `Category` WHERE `slug`='womens-dresses' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc11');
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) SELECT 'bt_2pc11_i1','bt_2pc11','/images/products/beechtree/beechtree-beige-red-floral-2-pc-printed.webp','Beige Red Floral 2 PC Printed — Beechtree',934,1400,0 FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc11');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc11_s','bt_2pc11','BT-2PC-11-S','S',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc11');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc11_s_init','bt_2pc11_s',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc11_s');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc11_m','bt_2pc11','BT-2PC-11-M','M',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc11');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc11_m_init','bt_2pc11_m',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc11_m');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc11_l','bt_2pc11','BT-2PC-11-L','L',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc11');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc11_l_init','bt_2pc11_l',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc11_l');

-- Fuchsia 2 PC Embroidered · AED 135 · S/M/XL
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'bt_2pc12','Fuchsia 2 PC Embroidered','beechtree-fuchsia-2-pc-embroidered','BT-2PC-12','Beechtree fuchsia 2 PC embroidered suit — shirt and trousers.','Fuchsia 2 PC embroidered suit by Beechtree: shirt and trousers.

- Pieces: 2 PC (shirt and trousers)
- Work: Embroidered
- Sizes available: S, M, XL
- Brand: Beechtree',(SELECT `id` FROM `Brand` WHERE `slug`='beechtree'),'cat_beechtree',13500,NULL,13500,'ACTIVE',true,false,false,'Fuchsia 2 PC Embroidered | Beechtree','Beechtree fuchsia 2 PC embroidered suit for AED 135. Sizes S, M, XL. Delivery across the UAE and worldwide from MALAKAND THREADS.','beechtree, 2 pc, embroidered, fuchsia',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Category` WHERE `id`='cat_beechtree');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc12',`id` FROM `Category` WHERE `slug`='beechtree' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc12');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc12',`id` FROM `Category` WHERE `slug`='branded-collections' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc12');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc12',`id` FROM `Category` WHERE `slug`='womens-dresses' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc12');
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) SELECT 'bt_2pc12_i1','bt_2pc12','/images/products/beechtree/beechtree-fuchsia-2-pc-embroidered.webp','Fuchsia 2 PC Embroidered — Beechtree',934,1400,0 FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc12');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc12_s','bt_2pc12','BT-2PC-12-S','S',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc12');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc12_s_init','bt_2pc12_s',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc12_s');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc12_m','bt_2pc12','BT-2PC-12-M','M',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc12');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc12_m_init','bt_2pc12_m',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc12_m');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc12_xl','bt_2pc12','BT-2PC-12-XL','XL',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc12');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc12_xl_init','bt_2pc12_xl',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc12_xl');

-- Blush Pink 2 PC Embroidered · AED 125 · S/M/L
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'bt_2pc13','Blush Pink 2 PC Embroidered','beechtree-blush-pink-2-pc-embroidered','BT-2PC-13','Beechtree blush pink 2 PC embroidered suit — shirt and trousers.','Blush Pink 2 PC embroidered suit by Beechtree: shirt and trousers.

- Pieces: 2 PC (shirt and trousers)
- Work: Embroidered
- Sizes available: S, M, L
- Brand: Beechtree',(SELECT `id` FROM `Brand` WHERE `slug`='beechtree'),'cat_beechtree',12500,NULL,12500,'ACTIVE',true,false,false,'Blush Pink 2 PC Embroidered | Beechtree','Beechtree blush pink 2 PC embroidered suit for AED 125. Sizes S, M, L. Delivery across the UAE and worldwide from MALAKAND THREADS.','beechtree, 2 pc, embroidered, blush pink',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Category` WHERE `id`='cat_beechtree');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc13',`id` FROM `Category` WHERE `slug`='beechtree' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc13');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc13',`id` FROM `Category` WHERE `slug`='branded-collections' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc13');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_2pc13',`id` FROM `Category` WHERE `slug`='womens-dresses' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc13');
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) SELECT 'bt_2pc13_i1','bt_2pc13','/images/products/beechtree/beechtree-blush-pink-2-pc-embroidered.webp','Blush Pink 2 PC Embroidered — Beechtree',934,1400,0 FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc13');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc13_s','bt_2pc13','BT-2PC-13-S','S',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc13');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc13_s_init','bt_2pc13_s',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc13_s');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc13_m','bt_2pc13','BT-2PC-13-M','M',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc13');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc13_m_init','bt_2pc13_m',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc13_m');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_2pc13_l','bt_2pc13','BT-2PC-13-L','L',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_2pc13');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_2pc13_l_init','bt_2pc13_l',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_2pc13_l');

-- Powder Blue 3 PC Embroidered · AED 149 · S/M/L
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'bt_3pc01','Powder Blue 3 PC Embroidered','beechtree-powder-blue-3-pc-embroidered','BT-3PC-01','Beechtree powder blue 3 PC embroidered suit — shirt, trousers and dupatta.','Powder Blue 3 PC embroidered suit by Beechtree: shirt, trousers and dupatta.

- Pieces: 3 PC (shirt, trousers and dupatta)
- Work: Embroidered
- Sizes available: S, M, L
- Brand: Beechtree',(SELECT `id` FROM `Brand` WHERE `slug`='beechtree'),'cat_beechtree',14900,NULL,14900,'ACTIVE',true,false,false,'Powder Blue 3 PC Embroidered | Beechtree','Beechtree powder blue 3 PC embroidered suit for AED 149. Sizes S, M, L. Delivery across the UAE and worldwide from MALAKAND THREADS.','beechtree, 3 pc, embroidered, powder blue',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Category` WHERE `id`='cat_beechtree');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_3pc01',`id` FROM `Category` WHERE `slug`='beechtree' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc01');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_3pc01',`id` FROM `Category` WHERE `slug`='branded-collections' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc01');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_3pc01',`id` FROM `Category` WHERE `slug`='womens-dresses' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc01');
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) SELECT 'bt_3pc01_i1','bt_3pc01','/images/products/beechtree/beechtree-powder-blue-3-pc-embroidered.webp','Powder Blue 3 PC Embroidered — Beechtree',934,1400,0 FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc01');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc01_s','bt_3pc01','BT-3PC-01-S','S',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc01');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc01_s_init','bt_3pc01_s',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc01_s');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc01_m','bt_3pc01','BT-3PC-01-M','M',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc01');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc01_m_init','bt_3pc01_m',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc01_m');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc01_l','bt_3pc01','BT-3PC-01-L','L',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc01');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc01_l_init','bt_3pc01_l',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc01_l');

-- Sage Green 3 PC Embroidered · AED 179 · XS/S/M/XL
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'bt_3pc02','Sage Green 3 PC Embroidered','beechtree-sage-green-3-pc-embroidered','BT-3PC-02','Beechtree sage green 3 PC embroidered suit — shirt, trousers and dupatta.','Sage Green 3 PC embroidered suit by Beechtree: shirt, trousers and dupatta.

- Pieces: 3 PC (shirt, trousers and dupatta)
- Work: Embroidered
- Sizes available: XS, S, M, XL
- Brand: Beechtree',(SELECT `id` FROM `Brand` WHERE `slug`='beechtree'),'cat_beechtree',17900,NULL,17900,'ACTIVE',true,false,false,'Sage Green 3 PC Embroidered | Beechtree','Beechtree sage green 3 PC embroidered suit for AED 179. Sizes XS, S, M, XL. Delivery across the UAE and worldwide from MALAKAND THREADS.','beechtree, 3 pc, embroidered, sage green',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Category` WHERE `id`='cat_beechtree');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_3pc02',`id` FROM `Category` WHERE `slug`='beechtree' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc02');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_3pc02',`id` FROM `Category` WHERE `slug`='branded-collections' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc02');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_3pc02',`id` FROM `Category` WHERE `slug`='womens-dresses' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc02');
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) SELECT 'bt_3pc02_i1','bt_3pc02','/images/products/beechtree/beechtree-sage-green-3-pc-embroidered.webp','Sage Green 3 PC Embroidered — Beechtree',934,1400,0 FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc02');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc02_xs','bt_3pc02','BT-3PC-02-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc02');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc02_xs_init','bt_3pc02_xs',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc02_xs');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc02_s','bt_3pc02','BT-3PC-02-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc02');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc02_s_init','bt_3pc02_s',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc02_s');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc02_m','bt_3pc02','BT-3PC-02-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc02');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc02_m_init','bt_3pc02_m',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc02_m');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc02_xl','bt_3pc02','BT-3PC-02-XL','XL',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc02');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc02_xl_init','bt_3pc02_xl',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc02_xl');

-- Mustard 3 PC Embroidered · AED 189 · S/M
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'bt_3pc03','Mustard 3 PC Embroidered','beechtree-mustard-3-pc-embroidered','BT-3PC-03','Beechtree mustard 3 PC embroidered suit — shirt, trousers and dupatta.','Mustard 3 PC embroidered suit by Beechtree: shirt, trousers and dupatta.

- Pieces: 3 PC (shirt, trousers and dupatta)
- Work: Embroidered
- Sizes available: S, M
- Brand: Beechtree',(SELECT `id` FROM `Brand` WHERE `slug`='beechtree'),'cat_beechtree',18900,NULL,18900,'ACTIVE',true,false,false,'Mustard 3 PC Embroidered | Beechtree','Beechtree mustard 3 PC embroidered suit for AED 189. Sizes S, M. Delivery across the UAE and worldwide from MALAKAND THREADS.','beechtree, 3 pc, embroidered, mustard',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Category` WHERE `id`='cat_beechtree');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_3pc03',`id` FROM `Category` WHERE `slug`='beechtree' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc03');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_3pc03',`id` FROM `Category` WHERE `slug`='branded-collections' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc03');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_3pc03',`id` FROM `Category` WHERE `slug`='womens-dresses' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc03');
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) SELECT 'bt_3pc03_i1','bt_3pc03','/images/products/beechtree/beechtree-mustard-3-pc-embroidered.webp','Mustard 3 PC Embroidered — Beechtree',934,1400,0 FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc03');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc03_s','bt_3pc03','BT-3PC-03-S','S',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc03');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc03_s_init','bt_3pc03_s',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc03_s');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc03_m','bt_3pc03','BT-3PC-03-M','M',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc03');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc03_m_init','bt_3pc03_m',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc03_m');

-- Black 3 PC Embroidered · AED 179 · S/M/L/XL
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'bt_3pc04','Black 3 PC Embroidered','beechtree-black-3-pc-embroidered','BT-3PC-04','Beechtree black 3 PC embroidered suit — shirt, trousers and dupatta.','Black 3 PC embroidered suit by Beechtree: shirt, trousers and dupatta.

- Pieces: 3 PC (shirt, trousers and dupatta)
- Work: Embroidered
- Sizes available: S, M, L, XL
- Brand: Beechtree',(SELECT `id` FROM `Brand` WHERE `slug`='beechtree'),'cat_beechtree',17900,NULL,17900,'ACTIVE',true,false,false,'Black 3 PC Embroidered | Beechtree','Beechtree black 3 PC embroidered suit for AED 179. Sizes S, M, L, XL. Delivery across the UAE and worldwide from MALAKAND THREADS.','beechtree, 3 pc, embroidered, black',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Category` WHERE `id`='cat_beechtree');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_3pc04',`id` FROM `Category` WHERE `slug`='beechtree' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc04');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_3pc04',`id` FROM `Category` WHERE `slug`='branded-collections' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc04');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_3pc04',`id` FROM `Category` WHERE `slug`='womens-dresses' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc04');
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) SELECT 'bt_3pc04_i1','bt_3pc04','/images/products/beechtree/beechtree-black-3-pc-embroidered.webp','Black 3 PC Embroidered — Beechtree',934,1400,0 FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc04');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc04_s','bt_3pc04','BT-3PC-04-S','S',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc04');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc04_s_init','bt_3pc04_s',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc04_s');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc04_m','bt_3pc04','BT-3PC-04-M','M',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc04');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc04_m_init','bt_3pc04_m',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc04_m');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc04_l','bt_3pc04','BT-3PC-04-L','L',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc04');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc04_l_init','bt_3pc04_l',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc04_l');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc04_xl','bt_3pc04','BT-3PC-04-XL','XL',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc04');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc04_xl_init','bt_3pc04_xl',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc04_xl');

-- Pista Green 3 PC Embroidered · AED 179 · S/M/L/XL
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'bt_3pc05','Pista Green 3 PC Embroidered','beechtree-pista-green-3-pc-embroidered','BT-3PC-05','Beechtree pista green 3 PC embroidered suit — shirt, trousers and dupatta.','Pista Green 3 PC embroidered suit by Beechtree: shirt, trousers and dupatta.

- Pieces: 3 PC (shirt, trousers and dupatta)
- Work: Embroidered
- Sizes available: S, M, L, XL
- Brand: Beechtree',(SELECT `id` FROM `Brand` WHERE `slug`='beechtree'),'cat_beechtree',17900,NULL,17900,'ACTIVE',true,false,false,'Pista Green 3 PC Embroidered | Beechtree','Beechtree pista green 3 PC embroidered suit for AED 179. Sizes S, M, L, XL. Delivery across the UAE and worldwide from MALAKAND THREADS.','beechtree, 3 pc, embroidered, pista green',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Category` WHERE `id`='cat_beechtree');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_3pc05',`id` FROM `Category` WHERE `slug`='beechtree' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc05');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_3pc05',`id` FROM `Category` WHERE `slug`='branded-collections' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc05');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_3pc05',`id` FROM `Category` WHERE `slug`='womens-dresses' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc05');
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) SELECT 'bt_3pc05_i1','bt_3pc05','/images/products/beechtree/beechtree-pista-green-3-pc-embroidered.webp','Pista Green 3 PC Embroidered — Beechtree',934,1400,0 FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc05');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc05_s','bt_3pc05','BT-3PC-05-S','S',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc05');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc05_s_init','bt_3pc05_s',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc05_s');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc05_m','bt_3pc05','BT-3PC-05-M','M',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc05');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc05_m_init','bt_3pc05_m',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc05_m');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc05_l','bt_3pc05','BT-3PC-05-L','L',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc05');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc05_l_init','bt_3pc05_l',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc05_l');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc05_xl','bt_3pc05','BT-3PC-05-XL','XL',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc05');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc05_xl_init','bt_3pc05_xl',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc05_xl');

-- Teal 3 PC Embroidered · AED 179 · S/M/L
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'bt_3pc06','Teal 3 PC Embroidered','beechtree-teal-3-pc-embroidered','BT-3PC-06','Beechtree teal 3 PC embroidered suit — shirt, trousers and dupatta.','Teal 3 PC embroidered suit by Beechtree: shirt, trousers and dupatta.

- Pieces: 3 PC (shirt, trousers and dupatta)
- Work: Embroidered
- Sizes available: S, M, L
- Brand: Beechtree',(SELECT `id` FROM `Brand` WHERE `slug`='beechtree'),'cat_beechtree',17900,NULL,17900,'ACTIVE',true,false,false,'Teal 3 PC Embroidered | Beechtree','Beechtree teal 3 PC embroidered suit for AED 179. Sizes S, M, L. Delivery across the UAE and worldwide from MALAKAND THREADS.','beechtree, 3 pc, embroidered, teal',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Category` WHERE `id`='cat_beechtree');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_3pc06',`id` FROM `Category` WHERE `slug`='beechtree' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc06');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_3pc06',`id` FROM `Category` WHERE `slug`='branded-collections' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc06');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_3pc06',`id` FROM `Category` WHERE `slug`='womens-dresses' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc06');
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) SELECT 'bt_3pc06_i1','bt_3pc06','/images/products/beechtree/beechtree-teal-3-pc-embroidered.webp','Teal 3 PC Embroidered — Beechtree',934,1400,0 FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc06');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc06_s','bt_3pc06','BT-3PC-06-S','S',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc06');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc06_s_init','bt_3pc06_s',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc06_s');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc06_m','bt_3pc06','BT-3PC-06-M','M',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc06');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc06_m_init','bt_3pc06_m',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc06_m');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc06_l','bt_3pc06','BT-3PC-06-L','L',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc06');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc06_l_init','bt_3pc06_l',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc06_l');

-- Sky Blue 3 PC Embroidered · AED 179 · S/M/L
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'bt_3pc07','Sky Blue 3 PC Embroidered','beechtree-sky-blue-3-pc-embroidered','BT-3PC-07','Beechtree sky blue 3 PC embroidered suit — shirt, trousers and dupatta.','Sky Blue 3 PC embroidered suit by Beechtree: shirt, trousers and dupatta.

- Pieces: 3 PC (shirt, trousers and dupatta)
- Work: Embroidered
- Sizes available: S, M, L
- Brand: Beechtree',(SELECT `id` FROM `Brand` WHERE `slug`='beechtree'),'cat_beechtree',17900,NULL,17900,'ACTIVE',true,false,false,'Sky Blue 3 PC Embroidered | Beechtree','Beechtree sky blue 3 PC embroidered suit for AED 179. Sizes S, M, L. Delivery across the UAE and worldwide from MALAKAND THREADS.','beechtree, 3 pc, embroidered, sky blue',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Category` WHERE `id`='cat_beechtree');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_3pc07',`id` FROM `Category` WHERE `slug`='beechtree' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc07');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_3pc07',`id` FROM `Category` WHERE `slug`='branded-collections' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc07');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_3pc07',`id` FROM `Category` WHERE `slug`='womens-dresses' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc07');
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) SELECT 'bt_3pc07_i1','bt_3pc07','/images/products/beechtree/beechtree-sky-blue-3-pc-embroidered.webp','Sky Blue 3 PC Embroidered — Beechtree',934,1400,0 FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc07');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc07_s','bt_3pc07','BT-3PC-07-S','S',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc07');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc07_s_init','bt_3pc07_s',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc07_s');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc07_m','bt_3pc07','BT-3PC-07-M','M',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc07');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc07_m_init','bt_3pc07_m',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc07_m');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc07_l','bt_3pc07','BT-3PC-07-L','L',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc07');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc07_l_init','bt_3pc07_l',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc07_l');

-- Fuchsia 3 PC Embroidered · AED 189 · S/M/L/XL
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'bt_3pc08','Fuchsia 3 PC Embroidered','beechtree-fuchsia-3-pc-embroidered','BT-3PC-08','Beechtree fuchsia 3 PC embroidered suit — shirt, trousers and dupatta.','Fuchsia 3 PC embroidered suit by Beechtree: shirt, trousers and dupatta.

- Pieces: 3 PC (shirt, trousers and dupatta)
- Work: Embroidered
- Sizes available: S, M, L, XL
- Brand: Beechtree',(SELECT `id` FROM `Brand` WHERE `slug`='beechtree'),'cat_beechtree',18900,NULL,18900,'ACTIVE',true,false,false,'Fuchsia 3 PC Embroidered | Beechtree','Beechtree fuchsia 3 PC embroidered suit for AED 189. Sizes S, M, L, XL. Delivery across the UAE and worldwide from MALAKAND THREADS.','beechtree, 3 pc, embroidered, fuchsia',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Category` WHERE `id`='cat_beechtree');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_3pc08',`id` FROM `Category` WHERE `slug`='beechtree' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc08');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_3pc08',`id` FROM `Category` WHERE `slug`='branded-collections' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc08');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_3pc08',`id` FROM `Category` WHERE `slug`='womens-dresses' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc08');
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) SELECT 'bt_3pc08_i1','bt_3pc08','/images/products/beechtree/beechtree-fuchsia-3-pc-embroidered.webp','Fuchsia 3 PC Embroidered — Beechtree',934,1400,0 FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc08');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc08_s','bt_3pc08','BT-3PC-08-S','S',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc08');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc08_s_init','bt_3pc08_s',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc08_s');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc08_m','bt_3pc08','BT-3PC-08-M','M',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc08');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc08_m_init','bt_3pc08_m',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc08_m');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc08_l','bt_3pc08','BT-3PC-08-L','L',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc08');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc08_l_init','bt_3pc08_l',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc08_l');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc08_xl','bt_3pc08','BT-3PC-08-XL','XL',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc08');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc08_xl_init','bt_3pc08_xl',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc08_xl');

-- Lime Yellow 3 PC Embroidered · AED 189 · S/M/L/XL
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'bt_3pc09','Lime Yellow 3 PC Embroidered','beechtree-lime-yellow-3-pc-embroidered','BT-3PC-09','Beechtree lime yellow 3 PC embroidered suit — shirt, trousers and dupatta.','Lime Yellow 3 PC embroidered suit by Beechtree: shirt, trousers and dupatta.

- Pieces: 3 PC (shirt, trousers and dupatta)
- Work: Embroidered
- Sizes available: S, M, L, XL
- Brand: Beechtree',(SELECT `id` FROM `Brand` WHERE `slug`='beechtree'),'cat_beechtree',18900,NULL,18900,'ACTIVE',true,false,false,'Lime Yellow 3 PC Embroidered | Beechtree','Beechtree lime yellow 3 PC embroidered suit for AED 189. Sizes S, M, L, XL. Delivery across the UAE and worldwide from MALAKAND THREADS.','beechtree, 3 pc, embroidered, lime yellow',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Category` WHERE `id`='cat_beechtree');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_3pc09',`id` FROM `Category` WHERE `slug`='beechtree' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc09');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_3pc09',`id` FROM `Category` WHERE `slug`='branded-collections' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc09');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_3pc09',`id` FROM `Category` WHERE `slug`='womens-dresses' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc09');
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) SELECT 'bt_3pc09_i1','bt_3pc09','/images/products/beechtree/beechtree-lime-yellow-3-pc-embroidered.webp','Lime Yellow 3 PC Embroidered — Beechtree',934,1400,0 FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc09');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc09_s','bt_3pc09','BT-3PC-09-S','S',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc09');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc09_s_init','bt_3pc09_s',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc09_s');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc09_m','bt_3pc09','BT-3PC-09-M','M',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc09');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc09_m_init','bt_3pc09_m',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc09_m');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc09_l','bt_3pc09','BT-3PC-09-L','L',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc09');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc09_l_init','bt_3pc09_l',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc09_l');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc09_xl','bt_3pc09','BT-3PC-09-XL','XL',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc09');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc09_xl_init','bt_3pc09_xl',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc09_xl');

-- Navy 3 PC Embroidered · AED 179 · S/M/L/XL
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'bt_3pc10','Navy 3 PC Embroidered','beechtree-navy-3-pc-embroidered','BT-3PC-10','Beechtree navy 3 PC embroidered suit — shirt, trousers and dupatta.','Navy 3 PC embroidered suit by Beechtree: shirt, trousers and dupatta.

- Pieces: 3 PC (shirt, trousers and dupatta)
- Work: Embroidered
- Sizes available: S, M, L, XL
- Brand: Beechtree',(SELECT `id` FROM `Brand` WHERE `slug`='beechtree'),'cat_beechtree',17900,NULL,17900,'ACTIVE',true,false,false,'Navy 3 PC Embroidered | Beechtree','Beechtree navy 3 PC embroidered suit for AED 179. Sizes S, M, L, XL. Delivery across the UAE and worldwide from MALAKAND THREADS.','beechtree, 3 pc, embroidered, navy',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Category` WHERE `id`='cat_beechtree');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_3pc10',`id` FROM `Category` WHERE `slug`='beechtree' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc10');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_3pc10',`id` FROM `Category` WHERE `slug`='branded-collections' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc10');
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'bt_3pc10',`id` FROM `Category` WHERE `slug`='womens-dresses' AND EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc10');
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) SELECT 'bt_3pc10_i1','bt_3pc10','/images/products/beechtree/beechtree-navy-3-pc-embroidered.webp','Navy 3 PC Embroidered — Beechtree',934,1400,0 FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc10');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc10_s','bt_3pc10','BT-3PC-10-S','S',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc10');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc10_s_init','bt_3pc10_s',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc10_s');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc10_m','bt_3pc10','BT-3PC-10-M','M',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc10');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc10_m_init','bt_3pc10_m',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc10_m');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc10_l','bt_3pc10','BT-3PC-10-L','L',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc10');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc10_l_init','bt_3pc10_l',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc10_l');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) SELECT 'bt_3pc10_xl','bt_3pc10','BT-3PC-10-XL','XL',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3) FROM DUAL WHERE EXISTS (SELECT 1 FROM `Product` WHERE `id`='bt_3pc10');
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) SELECT 'bt_3pc10_xl_init','bt_3pc10_xl',1,1,'INITIAL','Beechtree size list' FROM DUAL WHERE EXISTS (SELECT 1 FROM `ProductVariant` WHERE `id`='bt_3pc10_xl');
