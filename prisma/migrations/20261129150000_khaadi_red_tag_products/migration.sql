-- Khaadi (Red Tags) stock list (khaadi red tags 1.pdf / .xlsx): 32 articles with photos, sizes and stock.
-- Idempotent (INSERT IGNORE on fixed ids). Set stock per size = min(kurta, bottom) units from the list.

-- 1-26-440-A-D1 · AED 135
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_126440ad1','Mustard Embroidered 2-Piece Suit (Kurta & Pants)','khaadi-mustard-embroidered-2-piece-suit-1-26-440-a-d1','KH-1-26-440-A-D1','Khaadi red tag 2-piece embroidered mustard suit — kurta and pants. Article 1-26-440-A-D1.','Mustard 2-piece Khaadi suit with embroidered detailing: kurta and pants.

- Article code: 1-26-440-A-D1
- Pieces: 2-Piece (kurta and pants)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),13500,NULL,13500,'ACTIVE',true,false,false,'Mustard Embroidered 2-Piece Suit (Kurta & Pants) | Khaadi Red Tag 1-26-440-A-D1','Khaadi red tag mustard embroidered 2-piece suit (1-26-440-A-D1) for AED 135. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, 1-26-440-a-d1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126440ad1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126440ad1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126440ad1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126440ad1_i1','kh_126440ad1','/images/products/khaadi/khaadi-mustard-embroidered-kurta-pants-1-26-440-a-d1-hd-1.webp','Mustard Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 1-26-440-A-D1',800,1200,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126440ad1_i2','kh_126440ad1','/images/products/khaadi/khaadi-mustard-embroidered-kurta-pants-1-26-440-a-d1-hd-2.webp','Mustard Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 1-26-440-A-D1 (view 2)',800,1200,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126440ad1_xs','kh_126440ad1','KH-1-26-440-A-D1-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126440ad1_s','kh_126440ad1','KH-1-26-440-A-D1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126440ad1_s_init','kh_126440ad1_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126440ad1_m','kh_126440ad1','KH-1-26-440-A-D1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126440ad1_m_init','kh_126440ad1_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126440ad1_l','kh_126440ad1','KH-1-26-440-A-D1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126440ad1_l_init','kh_126440ad1_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126440ad1_xl','kh_126440ad1','KH-1-26-440-A-D1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126440ad1_xl_init','kh_126440ad1_xl',1,1,'INITIAL','Khaadi red tags stock list');

-- 1-26-440-A-E2 · AED 135
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_126440ae2','Dark Olive Embroidered 2-Piece Suit (Kurta & Pants)','khaadi-dark-olive-embroidered-2-piece-suit-1-26-440-a-e2','KH-1-26-440-A-E2','Khaadi red tag 2-piece embroidered dark olive suit — kurta and pants. Article 1-26-440-A-E2.','Dark Olive 2-piece Khaadi suit with embroidered detailing: kurta and pants.

- Article code: 1-26-440-A-E2
- Pieces: 2-Piece (kurta and pants)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),13500,NULL,13500,'ACTIVE',true,false,false,'Dark Olive Embroidered 2-Piece Suit (Kurta & Pants) | Khaadi Red Tag 1-26-440-A-E2','Khaadi red tag dark olive embroidered 2-piece suit (1-26-440-A-E2) for AED 135. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, 1-26-440-a-e2',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126440ae2',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126440ae2',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126440ae2',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126440ae2_i1','kh_126440ae2','/images/products/khaadi/khaadi-dark-olive-embroidered-kurta-pants-1-26-440-a-e2-hd-1.webp','Dark Olive Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 1-26-440-A-E2',800,1200,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126440ae2_i2','kh_126440ae2','/images/products/khaadi/khaadi-dark-olive-embroidered-kurta-pants-1-26-440-a-e2-hd-2.webp','Dark Olive Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 1-26-440-A-E2 (view 2)',800,1200,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126440ae2_xs','kh_126440ae2','KH-1-26-440-A-E2-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126440ae2_s','kh_126440ae2','KH-1-26-440-A-E2-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126440ae2_s_init','kh_126440ae2_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126440ae2_m','kh_126440ae2','KH-1-26-440-A-E2-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126440ae2_m_init','kh_126440ae2_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126440ae2_l','kh_126440ae2','KH-1-26-440-A-E2-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126440ae2_l_init','kh_126440ae2_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126440ae2_xl','kh_126440ae2','KH-1-26-440-A-E2-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126440ae2_xl_init','kh_126440ae2_xl',1,1,'INITIAL','Khaadi red tags stock list');

-- 1-26-440-A-F1 · AED 135
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_126440af1','Pistachio Embroidered 2-Piece Suit (Kurta & Pants)','khaadi-pistachio-embroidered-2-piece-suit-1-26-440-a-f1','KH-1-26-440-A-F1','Khaadi red tag 2-piece embroidered pistachio suit — kurta and pants. Article 1-26-440-A-F1.','Pistachio 2-piece Khaadi suit with embroidered detailing: kurta and pants.

- Article code: 1-26-440-A-F1
- Pieces: 2-Piece (kurta and pants)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),13500,NULL,13500,'ACTIVE',true,false,false,'Pistachio Embroidered 2-Piece Suit (Kurta & Pants) | Khaadi Red Tag 1-26-440-A-F1','Khaadi red tag pistachio embroidered 2-piece suit (1-26-440-A-F1) for AED 135. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, 1-26-440-a-f1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126440af1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126440af1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126440af1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126440af1_i1','kh_126440af1','/images/products/khaadi/khaadi-pistachio-embroidered-kurta-pants-1-26-440-a-f1-hd-1.webp','Pistachio Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 1-26-440-A-F1',800,1200,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126440af1_i2','kh_126440af1','/images/products/khaadi/khaadi-pistachio-embroidered-kurta-pants-1-26-440-a-f1-hd-2.webp','Pistachio Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 1-26-440-A-F1 (view 2)',800,1200,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126440af1_xs','kh_126440af1','KH-1-26-440-A-F1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126440af1_xs_init','kh_126440af1_xs',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126440af1_s','kh_126440af1','KH-1-26-440-A-F1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126440af1_s_init','kh_126440af1_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126440af1_m','kh_126440af1','KH-1-26-440-A-F1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126440af1_m_init','kh_126440af1_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126440af1_l','kh_126440af1','KH-1-26-440-A-F1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126440af1_l_init','kh_126440af1_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126440af1_xl','kh_126440af1','KH-1-26-440-A-F1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126440af1_xl_init','kh_126440af1_xl',1,1,'INITIAL','Khaadi red tags stock list');

-- 1-26-440-A-G2 · AED 125
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_126440ag2','Black Embroidered 2-Piece Suit (Kurta & Pants)','khaadi-black-embroidered-2-piece-suit-1-26-440-a-g2','KH-1-26-440-A-G2','Khaadi red tag 2-piece embroidered black suit — kurta and pants. Article 1-26-440-A-G2.','Black 2-piece Khaadi suit with embroidered detailing: kurta and pants.

- Article code: 1-26-440-A-G2
- Pieces: 2-Piece (kurta and pants)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),12500,NULL,12500,'ACTIVE',true,false,false,'Black Embroidered 2-Piece Suit (Kurta & Pants) | Khaadi Red Tag 1-26-440-A-G2','Khaadi red tag black embroidered 2-piece suit (1-26-440-A-G2) for AED 125. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, 1-26-440-a-g2',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126440ag2',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126440ag2',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126440ag2',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126440ag2_i1','kh_126440ag2','/images/products/khaadi/khaadi-black-embroidered-kurta-pants-1-26-440-a-g2-hd-1.webp','Black Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 1-26-440-A-G2',800,1200,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126440ag2_i2','kh_126440ag2','/images/products/khaadi/khaadi-black-embroidered-kurta-pants-1-26-440-a-g2-hd-2.webp','Black Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 1-26-440-A-G2 (view 2)',800,1200,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126440ag2_xs','kh_126440ag2','KH-1-26-440-A-G2-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126440ag2_s','kh_126440ag2','KH-1-26-440-A-G2-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126440ag2_s_init','kh_126440ag2_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126440ag2_m','kh_126440ag2','KH-1-26-440-A-G2-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126440ag2_m_init','kh_126440ag2_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126440ag2_l','kh_126440ag2','KH-1-26-440-A-G2-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126440ag2_l_init','kh_126440ag2_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126440ag2_xl','kh_126440ag2','KH-1-26-440-A-G2-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126440ag2_xl_init','kh_126440ag2_xl',1,1,'INITIAL','Khaadi red tags stock list');

-- 1-26-440-A-H2 · AED 125
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_126440ah2','Navy Blue Embroidered 2-Piece Suit (Kurta & Pants)','khaadi-navy-blue-embroidered-2-piece-suit-1-26-440-a-h2','KH-1-26-440-A-H2','Khaadi red tag 2-piece embroidered navy blue suit — kurta and pants. Article 1-26-440-A-H2.','Navy Blue 2-piece Khaadi suit with embroidered detailing: kurta and pants.

- Article code: 1-26-440-A-H2
- Pieces: 2-Piece (kurta and pants)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),12500,NULL,12500,'ACTIVE',true,false,false,'Navy Blue Embroidered 2-Piece Suit (Kurta & Pants) | Khaadi Red Tag 1-26-440-A-H2','Khaadi red tag navy blue embroidered 2-piece suit (1-26-440-A-H2) for AED 125. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, 1-26-440-a-h2',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126440ah2',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126440ah2',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126440ah2',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126440ah2_i1','kh_126440ah2','/images/products/khaadi/khaadi-navy-blue-embroidered-kurta-pants-1-26-440-a-h2-hd-1.webp','Navy Blue Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 1-26-440-A-H2',800,1200,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126440ah2_i2','kh_126440ah2','/images/products/khaadi/khaadi-navy-blue-embroidered-kurta-pants-1-26-440-a-h2-hd-2.webp','Navy Blue Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 1-26-440-A-H2 (view 2)',800,1200,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126440ah2_xs','kh_126440ah2','KH-1-26-440-A-H2-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126440ah2_xs_init','kh_126440ah2_xs',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126440ah2_s','kh_126440ah2','KH-1-26-440-A-H2-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126440ah2_s_init','kh_126440ah2_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126440ah2_m','kh_126440ah2','KH-1-26-440-A-H2-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126440ah2_m_init','kh_126440ah2_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126440ah2_l','kh_126440ah2','KH-1-26-440-A-H2-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126440ah2_l_init','kh_126440ah2_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126440ah2_xl','kh_126440ah2','KH-1-26-440-A-H2-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126440ah2_xl_init','kh_126440ah2_xl',1,1,'INITIAL','Khaadi red tags stock list');

-- 1-26-445-B-A-I2 · AED 149
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_126445bai2','Mustard Gold Embroidered 2-Piece Suit (Kurta & Pants)','khaadi-mustard-gold-embroidered-2-piece-suit-1-26-445-b-a-i2','KH-1-26-445-B-A-I2','Khaadi red tag 2-piece embroidered mustard gold suit — kurta and pants. Article 1-26-445-B-A-I2.','Mustard Gold 2-piece Khaadi suit with embroidered detailing: kurta and pants.

- Article code: 1-26-445-B-A-I2
- Pieces: 2-Piece (kurta and pants)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),14900,NULL,14900,'ACTIVE',true,false,false,'Mustard Gold Embroidered 2-Piece Suit (Kurta & Pants) | Khaadi Red Tag 1-26-445-B-A-I2','Khaadi red tag mustard gold embroidered 2-piece suit (1-26-445-B-A-I2) for AED 149. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, 1-26-445-b-a-i2',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126445bai2',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126445bai2',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126445bai2',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126445bai2_i1','kh_126445bai2','/images/products/khaadi/khaadi-mustard-gold-embroidered-kurta-pants-1-26-445-b-a-i2-hd-1.webp','Mustard Gold Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 1-26-445-B-A-I2',800,1200,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126445bai2_i2','kh_126445bai2','/images/products/khaadi/khaadi-mustard-gold-embroidered-kurta-pants-1-26-445-b-a-i2-hd-2.webp','Mustard Gold Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 1-26-445-B-A-I2 (view 2)',800,1200,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126445bai2_xs','kh_126445bai2','KH-1-26-445-B-A-I2-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126445bai2_s','kh_126445bai2','KH-1-26-445-B-A-I2-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126445bai2_s_init','kh_126445bai2_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126445bai2_m','kh_126445bai2','KH-1-26-445-B-A-I2-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126445bai2_m_init','kh_126445bai2_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126445bai2_l','kh_126445bai2','KH-1-26-445-B-A-I2-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126445bai2_l_init','kh_126445bai2_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126445bai2_xl','kh_126445bai2','KH-1-26-445-B-A-I2-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126445bai2_xl_init','kh_126445bai2_xl',1,1,'INITIAL','Khaadi red tags stock list');

-- 1-26-445-B-A-L2 · AED 139
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_126445bal2','Beige Embroidered 2-Piece Suit (Kurta & Pants)','khaadi-beige-embroidered-2-piece-suit-1-26-445-b-a-l2','KH-1-26-445-B-A-L2','Khaadi red tag 2-piece embroidered beige suit — kurta and pants. Article 1-26-445-B-A-L2.','Beige 2-piece Khaadi suit with embroidered detailing: kurta and pants.

- Article code: 1-26-445-B-A-L2
- Pieces: 2-Piece (kurta and pants)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),13900,NULL,13900,'ACTIVE',true,false,false,'Beige Embroidered 2-Piece Suit (Kurta & Pants) | Khaadi Red Tag 1-26-445-B-A-L2','Khaadi red tag beige embroidered 2-piece suit (1-26-445-B-A-L2) for AED 139. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, 1-26-445-b-a-l2',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126445bal2',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126445bal2',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126445bal2',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126445bal2_i1','kh_126445bal2','/images/products/khaadi/khaadi-beige-embroidered-kurta-pants-1-26-445-b-a-l2-hd-1.webp','Beige Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 1-26-445-B-A-L2',800,1200,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126445bal2_i2','kh_126445bal2','/images/products/khaadi/khaadi-beige-embroidered-kurta-pants-1-26-445-b-a-l2-hd-2.webp','Beige Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 1-26-445-B-A-L2 (view 2)',800,1200,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126445bal2_xs','kh_126445bal2','KH-1-26-445-B-A-L2-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126445bal2_xs_init','kh_126445bal2_xs',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126445bal2_s','kh_126445bal2','KH-1-26-445-B-A-L2-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126445bal2_s_init','kh_126445bal2_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126445bal2_m','kh_126445bal2','KH-1-26-445-B-A-L2-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126445bal2_m_init','kh_126445bal2_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126445bal2_l','kh_126445bal2','KH-1-26-445-B-A-L2-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126445bal2_l_init','kh_126445bal2_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126445bal2_xl','kh_126445bal2','KH-1-26-445-B-A-L2-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126445bal2_xl_init','kh_126445bal2_xl',1,1,'INITIAL','Khaadi red tags stock list');

-- 1-26-446-A-A1 · AED 135
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_126446aa1','Maroon Embroidered 2-Piece Suit (Kurta & Shalwar)','khaadi-maroon-embroidered-2-piece-suit-1-26-446-a-a1','KH-1-26-446-A-A1','Khaadi red tag 2-piece embroidered maroon suit — kurta and shalwar. Article 1-26-446-A-A1.','Maroon 2-piece Khaadi suit with embroidered detailing: kurta and shalwar.

- Article code: 1-26-446-A-A1
- Pieces: 2-Piece (kurta and shalwar)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),13500,NULL,13500,'ACTIVE',true,false,false,'Maroon Embroidered 2-Piece Suit (Kurta & Shalwar) | Khaadi Red Tag 1-26-446-A-A1','Khaadi red tag maroon embroidered 2-piece suit (1-26-446-A-A1) for AED 135. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, 1-26-446-a-a1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126446aa1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126446aa1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126446aa1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126446aa1_i1','kh_126446aa1','/images/products/khaadi/khaadi-maroon-embroidered-kurta-shalwar-1-26-446-a-a1-hd-1.webp','Maroon Embroidered 2-Piece Suit (Kurta & Shalwar) — Khaadi 1-26-446-A-A1',800,1200,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126446aa1_i2','kh_126446aa1','/images/products/khaadi/khaadi-maroon-embroidered-kurta-shalwar-1-26-446-a-a1-hd-2.webp','Maroon Embroidered 2-Piece Suit (Kurta & Shalwar) — Khaadi 1-26-446-A-A1 (view 2)',800,1200,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126446aa1_xs','kh_126446aa1','KH-1-26-446-A-A1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126446aa1_xs_init','kh_126446aa1_xs',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126446aa1_s','kh_126446aa1','KH-1-26-446-A-A1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126446aa1_s_init','kh_126446aa1_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126446aa1_m','kh_126446aa1','KH-1-26-446-A-A1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126446aa1_m_init','kh_126446aa1_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126446aa1_l','kh_126446aa1','KH-1-26-446-A-A1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126446aa1_l_init','kh_126446aa1_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126446aa1_xl','kh_126446aa1','KH-1-26-446-A-A1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126446aa1_xl_init','kh_126446aa1_xl',1,1,'INITIAL','Khaadi red tags stock list');

-- 1-26-446-A-D1 · AED 139
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_126446ad1','Rust Embroidered 2-Piece Suit (Kurta & Pants)','khaadi-rust-embroidered-2-piece-suit-1-26-446-a-d1','KH-1-26-446-A-D1','Khaadi red tag 2-piece embroidered rust suit — kurta and pants. Article 1-26-446-A-D1.','Rust 2-piece Khaadi suit with embroidered detailing: kurta and pants.

- Article code: 1-26-446-A-D1
- Pieces: 2-Piece (kurta and pants)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),13900,NULL,13900,'ACTIVE',true,false,false,'Rust Embroidered 2-Piece Suit (Kurta & Pants) | Khaadi Red Tag 1-26-446-A-D1','Khaadi red tag rust embroidered 2-piece suit (1-26-446-A-D1) for AED 139. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, 1-26-446-a-d1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126446ad1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126446ad1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126446ad1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126446ad1_i1','kh_126446ad1','/images/products/khaadi/khaadi-rust-embroidered-kurta-pants-1-26-446-a-d1-1.webp','Rust Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 1-26-446-A-D1',230,346,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126446ad1_i2','kh_126446ad1','/images/products/khaadi/khaadi-rust-embroidered-kurta-pants-1-26-446-a-d1-2.webp','Rust Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 1-26-446-A-D1 (view 2)',231,346,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126446ad1_s','kh_126446ad1','KH-1-26-446-A-D1-S','S',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126446ad1_s_init','kh_126446ad1_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126446ad1_m','kh_126446ad1','KH-1-26-446-A-D1-M','M',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126446ad1_m_init','kh_126446ad1_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126446ad1_l','kh_126446ad1','KH-1-26-446-A-D1-L','L',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126446ad1_l_init','kh_126446ad1_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126446ad1_xl','kh_126446ad1','KH-1-26-446-A-D1-XL','XL',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126446ad1_xl_init','kh_126446ad1_xl',1,1,'INITIAL','Khaadi red tags stock list');

-- 1-26-446-A-E1 · AED 139
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_126446ae1','Ivory & Blue Embroidered 2-Piece Suit (Kurta & Pants)','khaadi-ivory-blue-embroidered-2-piece-suit-1-26-446-a-e1','KH-1-26-446-A-E1','Khaadi red tag 2-piece embroidered ivory & blue suit — kurta and pants. Article 1-26-446-A-E1.','Ivory & Blue 2-piece Khaadi suit with embroidered detailing: kurta and pants.

- Article code: 1-26-446-A-E1
- Pieces: 2-Piece (kurta and pants)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),13900,NULL,13900,'ACTIVE',true,false,false,'Ivory & Blue Embroidered 2-Piece Suit (Kurta & Pants) | Khaadi Red Tag 1-26-446-A-E1','Khaadi red tag ivory & blue embroidered 2-piece suit (1-26-446-A-E1) for AED 139. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, 1-26-446-a-e1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126446ae1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126446ae1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126446ae1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126446ae1_i1','kh_126446ae1','/images/products/khaadi/khaadi-ivory-blue-embroidered-kurta-pants-1-26-446-a-e1-1.webp','Ivory & Blue Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 1-26-446-A-E1',230,345,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126446ae1_i2','kh_126446ae1','/images/products/khaadi/khaadi-ivory-blue-embroidered-kurta-pants-1-26-446-a-e1-2.webp','Ivory & Blue Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 1-26-446-A-E1 (view 2)',231,345,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126446ae1_xs','kh_126446ae1','KH-1-26-446-A-E1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126446ae1_xs_init','kh_126446ae1_xs',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126446ae1_s','kh_126446ae1','KH-1-26-446-A-E1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126446ae1_s_init','kh_126446ae1_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126446ae1_m','kh_126446ae1','KH-1-26-446-A-E1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126446ae1_m_init','kh_126446ae1_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126446ae1_l','kh_126446ae1','KH-1-26-446-A-E1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126446ae1_l_init','kh_126446ae1_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126446ae1_xl','kh_126446ae1','KH-1-26-446-A-E1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126446ae1_xl_init','kh_126446ae1_xl',1,1,'INITIAL','Khaadi red tags stock list');

-- 1-26-446-A-I1 · AED 135
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_126446ai1','Golden Yellow Embroidered 2-Piece Suit (Kurta & Pants)','khaadi-golden-yellow-embroidered-2-piece-suit-1-26-446-a-i1','KH-1-26-446-A-I1','Khaadi red tag 2-piece embroidered golden yellow suit — kurta and pants. Article 1-26-446-A-I1.','Golden Yellow 2-piece Khaadi suit with embroidered detailing: kurta and pants.

- Article code: 1-26-446-A-I1
- Pieces: 2-Piece (kurta and pants)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),13500,NULL,13500,'ACTIVE',true,false,false,'Golden Yellow Embroidered 2-Piece Suit (Kurta & Pants) | Khaadi Red Tag 1-26-446-A-I1','Khaadi red tag golden yellow embroidered 2-piece suit (1-26-446-A-I1) for AED 135. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, 1-26-446-a-i1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126446ai1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126446ai1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126446ai1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126446ai1_i1','kh_126446ai1','/images/products/khaadi/khaadi-golden-yellow-embroidered-kurta-pants-1-26-446-a-i1-1.webp','Golden Yellow Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 1-26-446-A-I1',230,345,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126446ai1_i2','kh_126446ai1','/images/products/khaadi/khaadi-golden-yellow-embroidered-kurta-pants-1-26-446-a-i1-2.webp','Golden Yellow Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 1-26-446-A-I1 (view 2)',231,345,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126446ai1_xs','kh_126446ai1','KH-1-26-446-A-I1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126446ai1_xs_init','kh_126446ai1_xs',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126446ai1_s','kh_126446ai1','KH-1-26-446-A-I1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126446ai1_s_init','kh_126446ai1_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126446ai1_m','kh_126446ai1','KH-1-26-446-A-I1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126446ai1_m_init','kh_126446ai1_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126446ai1_l','kh_126446ai1','KH-1-26-446-A-I1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126446ai1_l_init','kh_126446ai1_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126446ai1_xl','kh_126446ai1','KH-1-26-446-A-I1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126446ai1_xl_init','kh_126446ai1_xl',1,1,'INITIAL','Khaadi red tags stock list');

-- 1-26-446-A-K1 · AED 135
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_126446ak1','Bottle Green Embroidered 2-Piece Suit (Kurta & Pants)','khaadi-bottle-green-embroidered-2-piece-suit-1-26-446-a-k1','KH-1-26-446-A-K1','Khaadi red tag 2-piece embroidered bottle green suit — kurta and pants. Article 1-26-446-A-K1.','Bottle Green 2-piece Khaadi suit with embroidered detailing: kurta and pants.

- Article code: 1-26-446-A-K1
- Pieces: 2-Piece (kurta and pants)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),13500,NULL,13500,'ACTIVE',true,false,false,'Bottle Green Embroidered 2-Piece Suit (Kurta & Pants) | Khaadi Red Tag 1-26-446-A-K1','Khaadi red tag bottle green embroidered 2-piece suit (1-26-446-A-K1) for AED 135. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, 1-26-446-a-k1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126446ak1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126446ak1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_126446ak1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126446ak1_i1','kh_126446ak1','/images/products/khaadi/khaadi-bottle-green-embroidered-kurta-pants-1-26-446-a-k1-1.webp','Bottle Green Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 1-26-446-A-K1',230,345,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_126446ak1_i2','kh_126446ak1','/images/products/khaadi/khaadi-bottle-green-embroidered-kurta-pants-1-26-446-a-k1-2.webp','Bottle Green Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 1-26-446-A-K1 (view 2)',231,345,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126446ak1_xs','kh_126446ak1','KH-1-26-446-A-K1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126446ak1_xs_init','kh_126446ak1_xs',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126446ak1_s','kh_126446ak1','KH-1-26-446-A-K1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126446ak1_s_init','kh_126446ak1_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126446ak1_m','kh_126446ak1','KH-1-26-446-A-K1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126446ak1_m_init','kh_126446ak1_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126446ak1_l','kh_126446ak1','KH-1-26-446-A-K1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126446ak1_l_init','kh_126446ak1_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_126446ak1_xl','kh_126446ak1','KH-1-26-446-A-K1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_126446ak1_xl_init','kh_126446ak1_xl',1,1,'INITIAL','Khaadi red tags stock list');

-- 2-26-407-A-A1 · AED 160
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_226407aa1','Red Embroidered 2-Piece Suit (Kurta & Pants)','khaadi-red-embroidered-2-piece-suit-2-26-407-a-a1','KH-2-26-407-A-A1','Khaadi red tag 2-piece embroidered red suit — kurta and pants. Article 2-26-407-A-A1.','Red 2-piece Khaadi suit with embroidered detailing: kurta and pants.

- Article code: 2-26-407-A-A1
- Pieces: 2-Piece (kurta and pants)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),16000,NULL,16000,'ACTIVE',true,false,false,'Red Embroidered 2-Piece Suit (Kurta & Pants) | Khaadi Red Tag 2-26-407-A-A1','Khaadi red tag red embroidered 2-piece suit (2-26-407-A-A1) for AED 160. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, 2-26-407-a-a1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226407aa1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226407aa1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226407aa1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226407aa1_i1','kh_226407aa1','/images/products/khaadi/khaadi-red-embroidered-kurta-pants-2-26-407-a-a1-1.webp','Red Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 2-26-407-A-A1',230,345,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226407aa1_i2','kh_226407aa1','/images/products/khaadi/khaadi-red-embroidered-kurta-pants-2-26-407-a-a1-2.webp','Red Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 2-26-407-A-A1 (view 2)',231,345,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407aa1_xs','kh_226407aa1','KH-2-26-407-A-A1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407aa1_xs_init','kh_226407aa1_xs',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407aa1_s','kh_226407aa1','KH-2-26-407-A-A1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407aa1_s_init','kh_226407aa1_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407aa1_m','kh_226407aa1','KH-2-26-407-A-A1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407aa1_m_init','kh_226407aa1_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407aa1_l','kh_226407aa1','KH-2-26-407-A-A1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407aa1_l_init','kh_226407aa1_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407aa1_xl','kh_226407aa1','KH-2-26-407-A-A1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407aa1_xl_init','kh_226407aa1_xl',1,1,'INITIAL','Khaadi red tags stock list');

-- 2-26-407-A-B1 · AED 160
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_226407ab1','Plum Embroidered 2-Piece Suit (Kurta & Pants)','khaadi-plum-embroidered-2-piece-suit-2-26-407-a-b1','KH-2-26-407-A-B1','Khaadi red tag 2-piece embroidered plum suit — kurta and pants. Article 2-26-407-A-B1.','Plum 2-piece Khaadi suit with embroidered detailing: kurta and pants.

- Article code: 2-26-407-A-B1
- Pieces: 2-Piece (kurta and pants)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),16000,NULL,16000,'ACTIVE',true,false,false,'Plum Embroidered 2-Piece Suit (Kurta & Pants) | Khaadi Red Tag 2-26-407-A-B1','Khaadi red tag plum embroidered 2-piece suit (2-26-407-A-B1) for AED 160. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, 2-26-407-a-b1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226407ab1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226407ab1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226407ab1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226407ab1_i1','kh_226407ab1','/images/products/khaadi/khaadi-plum-embroidered-kurta-pants-2-26-407-a-b1-1.webp','Plum Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 2-26-407-A-B1',230,345,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226407ab1_i2','kh_226407ab1','/images/products/khaadi/khaadi-plum-embroidered-kurta-pants-2-26-407-a-b1-2.webp','Plum Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 2-26-407-A-B1 (view 2)',231,345,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407ab1_xs','kh_226407ab1','KH-2-26-407-A-B1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407ab1_xs_init','kh_226407ab1_xs',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407ab1_s','kh_226407ab1','KH-2-26-407-A-B1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407ab1_s_init','kh_226407ab1_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407ab1_m','kh_226407ab1','KH-2-26-407-A-B1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407ab1_m_init','kh_226407ab1_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407ab1_l','kh_226407ab1','KH-2-26-407-A-B1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407ab1_l_init','kh_226407ab1_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407ab1_xl','kh_226407ab1','KH-2-26-407-A-B1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407ab1_xl_init','kh_226407ab1_xl',1,1,'INITIAL','Khaadi red tags stock list');

-- 2-26-407-A-C1 · AED 160
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_226407ac1','Teal Embroidered 2-Piece Suit (Kurta & Pants)','khaadi-teal-embroidered-2-piece-suit-2-26-407-a-c1','KH-2-26-407-A-C1','Khaadi red tag 2-piece embroidered teal suit — kurta and pants. Article 2-26-407-A-C1.','Teal 2-piece Khaadi suit with embroidered detailing: kurta and pants.

- Article code: 2-26-407-A-C1
- Pieces: 2-Piece (kurta and pants)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),16000,NULL,16000,'ACTIVE',true,false,false,'Teal Embroidered 2-Piece Suit (Kurta & Pants) | Khaadi Red Tag 2-26-407-A-C1','Khaadi red tag teal embroidered 2-piece suit (2-26-407-A-C1) for AED 160. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, 2-26-407-a-c1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226407ac1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226407ac1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226407ac1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226407ac1_i1','kh_226407ac1','/images/products/khaadi/khaadi-teal-embroidered-kurta-pants-2-26-407-a-c1-hd-1.webp','Teal Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 2-26-407-A-C1',800,1200,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226407ac1_i2','kh_226407ac1','/images/products/khaadi/khaadi-teal-embroidered-kurta-pants-2-26-407-a-c1-hd-2.webp','Teal Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 2-26-407-A-C1 (view 2)',800,1200,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407ac1_xs','kh_226407ac1','KH-2-26-407-A-C1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407ac1_xs_init','kh_226407ac1_xs',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407ac1_s','kh_226407ac1','KH-2-26-407-A-C1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407ac1_s_init','kh_226407ac1_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407ac1_m','kh_226407ac1','KH-2-26-407-A-C1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407ac1_m_init','kh_226407ac1_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407ac1_l','kh_226407ac1','KH-2-26-407-A-C1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407ac1_l_init','kh_226407ac1_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407ac1_xl','kh_226407ac1','KH-2-26-407-A-C1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407ac1_xl_init','kh_226407ac1_xl',1,1,'INITIAL','Khaadi red tags stock list');

-- 2-26-407-A-E1 · AED 160
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_226407ae1','Off-White Embroidered 2-Piece Suit (Kurta & Pants)','khaadi-off-white-embroidered-2-piece-suit-2-26-407-a-e1','KH-2-26-407-A-E1','Khaadi red tag 2-piece embroidered off-white suit — kurta and pants. Article 2-26-407-A-E1.','Off-White 2-piece Khaadi suit with embroidered detailing: kurta and pants.

- Article code: 2-26-407-A-E1
- Pieces: 2-Piece (kurta and pants)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),16000,NULL,16000,'ACTIVE',true,false,false,'Off-White Embroidered 2-Piece Suit (Kurta & Pants) | Khaadi Red Tag 2-26-407-A-E1','Khaadi red tag off-white embroidered 2-piece suit (2-26-407-A-E1) for AED 160. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, 2-26-407-a-e1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226407ae1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226407ae1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226407ae1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226407ae1_i1','kh_226407ae1','/images/products/khaadi/khaadi-off-white-embroidered-kurta-pants-2-26-407-a-e1-hd-1.webp','Off-White Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 2-26-407-A-E1',800,1200,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226407ae1_i2','kh_226407ae1','/images/products/khaadi/khaadi-off-white-embroidered-kurta-pants-2-26-407-a-e1-hd-2.webp','Off-White Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 2-26-407-A-E1 (view 2)',800,1200,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407ae1_xs','kh_226407ae1','KH-2-26-407-A-E1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407ae1_xs_init','kh_226407ae1_xs',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407ae1_s','kh_226407ae1','KH-2-26-407-A-E1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407ae1_s_init','kh_226407ae1_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407ae1_m','kh_226407ae1','KH-2-26-407-A-E1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407ae1_m_init','kh_226407ae1_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407ae1_l','kh_226407ae1','KH-2-26-407-A-E1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407ae1_l_init','kh_226407ae1_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407ae1_xl','kh_226407ae1','KH-2-26-407-A-E1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407ae1_xl_init','kh_226407ae1_xl',1,1,'INITIAL','Khaadi red tags stock list');

-- 2-26-407-A-F1 · AED 169
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_226407af1','Black Embroidered 2-Piece Suit (Kurta & Pants)','khaadi-black-embroidered-2-piece-suit-2-26-407-a-f1','KH-2-26-407-A-F1','Khaadi red tag 2-piece embroidered black suit — kurta and pants. Article 2-26-407-A-F1.','Black 2-piece Khaadi suit with embroidered detailing: kurta and pants.

- Article code: 2-26-407-A-F1
- Pieces: 2-Piece (kurta and pants)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),16900,NULL,16900,'ACTIVE',true,false,false,'Black Embroidered 2-Piece Suit (Kurta & Pants) | Khaadi Red Tag 2-26-407-A-F1','Khaadi red tag black embroidered 2-piece suit (2-26-407-A-F1) for AED 169. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, 2-26-407-a-f1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226407af1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226407af1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226407af1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226407af1_i1','kh_226407af1','/images/products/khaadi/khaadi-black-embroidered-kurta-pants-2-26-407-a-f1-hd-1.webp','Black Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 2-26-407-A-F1',800,1200,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226407af1_i2','kh_226407af1','/images/products/khaadi/khaadi-black-embroidered-kurta-pants-2-26-407-a-f1-hd-2.webp','Black Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 2-26-407-A-F1 (view 2)',800,1200,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407af1_xs','kh_226407af1','KH-2-26-407-A-F1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407af1_xs_init','kh_226407af1_xs',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407af1_s','kh_226407af1','KH-2-26-407-A-F1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407af1_s_init','kh_226407af1_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407af1_m','kh_226407af1','KH-2-26-407-A-F1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407af1_m_init','kh_226407af1_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407af1_l','kh_226407af1','KH-2-26-407-A-F1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407af1_l_init','kh_226407af1_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407af1_xl','kh_226407af1','KH-2-26-407-A-F1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407af1_xl_init','kh_226407af1_xl',1,1,'INITIAL','Khaadi red tags stock list');

-- 2-26-407-A-G1 · AED 189
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_226407ag1','Emerald Green Embroidered 2-Piece Suit (Kurta & Pants)','khaadi-emerald-green-embroidered-2-piece-suit-2-26-407-a-g1','KH-2-26-407-A-G1','Khaadi red tag 2-piece embroidered emerald green suit — kurta and pants. Article 2-26-407-A-G1.','Emerald Green 2-piece Khaadi suit with embroidered detailing: kurta and pants.

- Article code: 2-26-407-A-G1
- Pieces: 2-Piece (kurta and pants)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),18900,NULL,18900,'ACTIVE',true,false,false,'Emerald Green Embroidered 2-Piece Suit (Kurta & Pants) | Khaadi Red Tag 2-26-407-A-G1','Khaadi red tag emerald green embroidered 2-piece suit (2-26-407-A-G1) for AED 189. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, 2-26-407-a-g1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226407ag1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226407ag1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226407ag1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226407ag1_i1','kh_226407ag1','/images/products/khaadi/khaadi-emerald-green-embroidered-kurta-pants-2-26-407-a-g1-hd-1.webp','Emerald Green Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 2-26-407-A-G1',800,1200,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226407ag1_i2','kh_226407ag1','/images/products/khaadi/khaadi-emerald-green-embroidered-kurta-pants-2-26-407-a-g1-hd-2.webp','Emerald Green Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi 2-26-407-A-G1 (view 2)',800,1200,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407ag1_xs','kh_226407ag1','KH-2-26-407-A-G1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407ag1_xs_init','kh_226407ag1_xs',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407ag1_s','kh_226407ag1','KH-2-26-407-A-G1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407ag1_s_init','kh_226407ag1_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407ag1_m','kh_226407ag1','KH-2-26-407-A-G1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407ag1_m_init','kh_226407ag1_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407ag1_l','kh_226407ag1','KH-2-26-407-A-G1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407ag1_l_init','kh_226407ag1_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407ag1_xl','kh_226407ag1','KH-2-26-407-A-G1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407ag1_xl_init','kh_226407ag1_xl',1,1,'INITIAL','Khaadi red tags stock list');

-- 2-26-407-A-H1 · AED 169
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_226407ah1','Navy Blue Embroidered 2-Piece Suit (Kurta & Shalwar)','khaadi-navy-blue-embroidered-2-piece-suit-2-26-407-a-h1','KH-2-26-407-A-H1','Khaadi red tag 2-piece embroidered navy blue suit — kurta and shalwar. Article 2-26-407-A-H1.','Navy Blue 2-piece Khaadi suit with embroidered detailing: kurta and shalwar.

- Article code: 2-26-407-A-H1
- Pieces: 2-Piece (kurta and shalwar)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),16900,NULL,16900,'ACTIVE',true,false,false,'Navy Blue Embroidered 2-Piece Suit (Kurta & Shalwar) | Khaadi Red Tag 2-26-407-A-H1','Khaadi red tag navy blue embroidered 2-piece suit (2-26-407-A-H1) for AED 169. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, 2-26-407-a-h1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226407ah1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226407ah1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226407ah1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226407ah1_i1','kh_226407ah1','/images/products/khaadi/khaadi-navy-blue-embroidered-kurta-shalwar-2-26-407-a-h1-hd-1.webp','Navy Blue Embroidered 2-Piece Suit (Kurta & Shalwar) — Khaadi 2-26-407-A-H1',800,1200,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226407ah1_i2','kh_226407ah1','/images/products/khaadi/khaadi-navy-blue-embroidered-kurta-shalwar-2-26-407-a-h1-hd-2.webp','Navy Blue Embroidered 2-Piece Suit (Kurta & Shalwar) — Khaadi 2-26-407-A-H1 (view 2)',800,1200,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407ah1_xs','kh_226407ah1','KH-2-26-407-A-H1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407ah1_xs_init','kh_226407ah1_xs',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407ah1_s','kh_226407ah1','KH-2-26-407-A-H1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407ah1_s_init','kh_226407ah1_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407ah1_m','kh_226407ah1','KH-2-26-407-A-H1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407ah1_m_init','kh_226407ah1_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407ah1_l','kh_226407ah1','KH-2-26-407-A-H1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407ah1_l_init','kh_226407ah1_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407ah1_xl','kh_226407ah1','KH-2-26-407-A-H1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407ah1_xl_init','kh_226407ah1_xl',1,1,'INITIAL','Khaadi red tags stock list');

-- 2-26-407-A-J1 · AED 169
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_226407aj1','Chocolate Brown Embroidered 2-Piece Suit (Kurta & Shalwar)','khaadi-chocolate-brown-embroidered-2-piece-suit-2-26-407-a-j1','KH-2-26-407-A-J1','Khaadi red tag 2-piece embroidered chocolate brown suit — kurta and shalwar. Article 2-26-407-A-J1.','Chocolate Brown 2-piece Khaadi suit with embroidered detailing: kurta and shalwar.

- Article code: 2-26-407-A-J1
- Pieces: 2-Piece (kurta and shalwar)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),16900,NULL,16900,'ACTIVE',true,false,false,'Chocolate Brown Embroidered 2-Piece Suit (Kurta & Shalwar) | Khaadi Red Tag 2-26-407-A-J1','Khaadi red tag chocolate brown embroidered 2-piece suit (2-26-407-A-J1) for AED 169. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, 2-26-407-a-j1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226407aj1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226407aj1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226407aj1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226407aj1_i1','kh_226407aj1','/images/products/khaadi/khaadi-chocolate-brown-embroidered-kurta-shalwar-2-26-407-a-j1-hd-1.webp','Chocolate Brown Embroidered 2-Piece Suit (Kurta & Shalwar) — Khaadi 2-26-407-A-J1',800,1200,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226407aj1_i2','kh_226407aj1','/images/products/khaadi/khaadi-chocolate-brown-embroidered-kurta-shalwar-2-26-407-a-j1-hd-2.webp','Chocolate Brown Embroidered 2-Piece Suit (Kurta & Shalwar) — Khaadi 2-26-407-A-J1 (view 2)',800,1200,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407aj1_xs','kh_226407aj1','KH-2-26-407-A-J1-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407aj1_s','kh_226407aj1','KH-2-26-407-A-J1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407aj1_s_init','kh_226407aj1_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407aj1_m','kh_226407aj1','KH-2-26-407-A-J1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407aj1_m_init','kh_226407aj1_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407aj1_l','kh_226407aj1','KH-2-26-407-A-J1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407aj1_l_init','kh_226407aj1_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226407aj1_xl','kh_226407aj1','KH-2-26-407-A-J1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226407aj1_xl_init','kh_226407aj1_xl',1,1,'INITIAL','Khaadi red tags stock list');

-- 2-26-411-A-A1 · AED 210
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_226411aa1','Black Embroidered 3-Piece Suit (Kurta, Pants & Dupatta)','khaadi-black-embroidered-3-piece-suit-2-26-411-a-a1','KH-2-26-411-A-A1','Khaadi red tag 3-piece embroidered black suit — kurta, pants and dupatta. Article 2-26-411-A-A1.','Black 3-piece Khaadi suit with embroidered detailing: kurta, pants and dupatta.

- Article code: 2-26-411-A-A1
- Pieces: 3-Piece (kurta, pants and dupatta)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),21000,NULL,21000,'ACTIVE',true,false,false,'Black Embroidered 3-Piece Suit (Kurta, Pants & Dupatta) | Khaadi Red Tag 2-26-411-A-A1','Khaadi red tag black embroidered 3-piece suit (2-26-411-A-A1) for AED 210. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, 2-26-411-a-a1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226411aa1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226411aa1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226411aa1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226411aa1_i1','kh_226411aa1','/images/products/khaadi/khaadi-black-embroidered-kurta-pants-dupatta-2-26-411-a-a1-hd-1.webp','Black Embroidered 3-Piece Suit (Kurta, Pants & Dupatta) — Khaadi 2-26-411-A-A1',800,1200,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226411aa1_i2','kh_226411aa1','/images/products/khaadi/khaadi-black-embroidered-kurta-pants-dupatta-2-26-411-a-a1-hd-2.webp','Black Embroidered 3-Piece Suit (Kurta, Pants & Dupatta) — Khaadi 2-26-411-A-A1 (view 2)',800,1200,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411aa1_xs','kh_226411aa1','KH-2-26-411-A-A1-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411aa1_s','kh_226411aa1','KH-2-26-411-A-A1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411aa1_s_init','kh_226411aa1_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411aa1_m','kh_226411aa1','KH-2-26-411-A-A1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411aa1_m_init','kh_226411aa1_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411aa1_l','kh_226411aa1','KH-2-26-411-A-A1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411aa1_l_init','kh_226411aa1_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411aa1_xl','kh_226411aa1','KH-2-26-411-A-A1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411aa1_xl_init','kh_226411aa1_xl',1,1,'INITIAL','Khaadi red tags stock list');

-- 2-26-411-A-B1 · AED 210
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_226411ab1','Maroon Embroidered 3-Piece Suit (Kurta, Pants & Dupatta)','khaadi-maroon-embroidered-3-piece-suit-2-26-411-a-b1','KH-2-26-411-A-B1','Khaadi red tag 3-piece embroidered maroon suit — kurta, pants and dupatta. Article 2-26-411-A-B1.','Maroon 3-piece Khaadi suit with embroidered detailing: kurta, pants and dupatta.

- Article code: 2-26-411-A-B1
- Pieces: 3-Piece (kurta, pants and dupatta)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),21000,NULL,21000,'ACTIVE',true,false,false,'Maroon Embroidered 3-Piece Suit (Kurta, Pants & Dupatta) | Khaadi Red Tag 2-26-411-A-B1','Khaadi red tag maroon embroidered 3-piece suit (2-26-411-A-B1) for AED 210. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, 2-26-411-a-b1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226411ab1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226411ab1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226411ab1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226411ab1_i1','kh_226411ab1','/images/products/khaadi/khaadi-maroon-embroidered-kurta-pants-dupatta-2-26-411-a-b1-hd-1.webp','Maroon Embroidered 3-Piece Suit (Kurta, Pants & Dupatta) — Khaadi 2-26-411-A-B1',800,1200,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226411ab1_i2','kh_226411ab1','/images/products/khaadi/khaadi-maroon-embroidered-kurta-pants-dupatta-2-26-411-a-b1-hd-2.webp','Maroon Embroidered 3-Piece Suit (Kurta, Pants & Dupatta) — Khaadi 2-26-411-A-B1 (view 2)',800,1200,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ab1_xs','kh_226411ab1','KH-2-26-411-A-B1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ab1_xs_init','kh_226411ab1_xs',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ab1_s','kh_226411ab1','KH-2-26-411-A-B1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ab1_s_init','kh_226411ab1_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ab1_m','kh_226411ab1','KH-2-26-411-A-B1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ab1_m_init','kh_226411ab1_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ab1_l','kh_226411ab1','KH-2-26-411-A-B1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ab1_l_init','kh_226411ab1_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ab1_xl','kh_226411ab1','KH-2-26-411-A-B1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ab1_xl_init','kh_226411ab1_xl',1,1,'INITIAL','Khaadi red tags stock list');

-- 2-26-411-A-C1 · AED 210
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_226411ac1','Cocoa Brown Embroidered 3-Piece Suit (Kurta, Pants & Dupatta)','khaadi-cocoa-brown-embroidered-3-piece-suit-2-26-411-a-c1','KH-2-26-411-A-C1','Khaadi red tag 3-piece embroidered cocoa brown suit — kurta, pants and dupatta. Article 2-26-411-A-C1.','Cocoa Brown 3-piece Khaadi suit with embroidered detailing: kurta, pants and dupatta.

- Article code: 2-26-411-A-C1
- Pieces: 3-Piece (kurta, pants and dupatta)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),21000,NULL,21000,'ACTIVE',true,false,false,'Cocoa Brown Embroidered 3-Piece Suit (Kurta, Pants & Dupatta) | Khaadi Red Tag 2-26-411-A-C1','Khaadi red tag cocoa brown embroidered 3-piece suit (2-26-411-A-C1) for AED 210. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, 2-26-411-a-c1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226411ac1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226411ac1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226411ac1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226411ac1_i1','kh_226411ac1','/images/products/khaadi/khaadi-cocoa-brown-embroidered-kurta-pants-dupatta-2-26-411-a-c1-hd-1.webp','Cocoa Brown Embroidered 3-Piece Suit (Kurta, Pants & Dupatta) — Khaadi 2-26-411-A-C1',800,1200,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226411ac1_i2','kh_226411ac1','/images/products/khaadi/khaadi-cocoa-brown-embroidered-kurta-pants-dupatta-2-26-411-a-c1-hd-2.webp','Cocoa Brown Embroidered 3-Piece Suit (Kurta, Pants & Dupatta) — Khaadi 2-26-411-A-C1 (view 2)',800,1200,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ac1_xs','kh_226411ac1','KH-2-26-411-A-C1-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ac1_s','kh_226411ac1','KH-2-26-411-A-C1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ac1_s_init','kh_226411ac1_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ac1_m','kh_226411ac1','KH-2-26-411-A-C1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ac1_m_init','kh_226411ac1_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ac1_l','kh_226411ac1','KH-2-26-411-A-C1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ac1_l_init','kh_226411ac1_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ac1_xl','kh_226411ac1','KH-2-26-411-A-C1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ac1_xl_init','kh_226411ac1_xl',1,1,'INITIAL','Khaadi red tags stock list');

-- 2-26-411-A-D1 · AED 249
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_226411ad1','Teal Embroidered 3-Piece Suit (Kurta, Pants & Dupatta)','khaadi-teal-embroidered-3-piece-suit-2-26-411-a-d1','KH-2-26-411-A-D1','Khaadi red tag 3-piece embroidered teal suit — kurta, pants and dupatta. Article 2-26-411-A-D1.','Teal 3-piece Khaadi suit with embroidered detailing: kurta, pants and dupatta.

- Article code: 2-26-411-A-D1
- Pieces: 3-Piece (kurta, pants and dupatta)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),24900,NULL,24900,'ACTIVE',true,false,false,'Teal Embroidered 3-Piece Suit (Kurta, Pants & Dupatta) | Khaadi Red Tag 2-26-411-A-D1','Khaadi red tag teal embroidered 3-piece suit (2-26-411-A-D1) for AED 249. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, 2-26-411-a-d1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226411ad1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226411ad1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226411ad1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226411ad1_i1','kh_226411ad1','/images/products/khaadi/khaadi-teal-embroidered-kurta-pants-dupatta-2-26-411-a-d1-hd-1.webp','Teal Embroidered 3-Piece Suit (Kurta, Pants & Dupatta) — Khaadi 2-26-411-A-D1',800,1200,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226411ad1_i2','kh_226411ad1','/images/products/khaadi/khaadi-teal-embroidered-kurta-pants-dupatta-2-26-411-a-d1-hd-2.webp','Teal Embroidered 3-Piece Suit (Kurta, Pants & Dupatta) — Khaadi 2-26-411-A-D1 (view 2)',800,1200,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ad1_xs','kh_226411ad1','KH-2-26-411-A-D1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ad1_xs_init','kh_226411ad1_xs',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ad1_s','kh_226411ad1','KH-2-26-411-A-D1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ad1_s_init','kh_226411ad1_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ad1_m','kh_226411ad1','KH-2-26-411-A-D1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ad1_m_init','kh_226411ad1_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ad1_l','kh_226411ad1','KH-2-26-411-A-D1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ad1_l_init','kh_226411ad1_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ad1_xl','kh_226411ad1','KH-2-26-411-A-D1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ad1_xl_init','kh_226411ad1_xl',1,1,'INITIAL','Khaadi red tags stock list');

-- 2-26-411-A-E1 · AED 225
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_226411ae1','Mustard Embroidered 3-Piece Suit (Kurta, Pants & Dupatta)','khaadi-mustard-embroidered-3-piece-suit-2-26-411-a-e1','KH-2-26-411-A-E1','Khaadi red tag 3-piece embroidered mustard suit — kurta, pants and dupatta. Article 2-26-411-A-E1.','Mustard 3-piece Khaadi suit with embroidered detailing: kurta, pants and dupatta.

- Article code: 2-26-411-A-E1
- Pieces: 3-Piece (kurta, pants and dupatta)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),22500,NULL,22500,'ACTIVE',true,false,false,'Mustard Embroidered 3-Piece Suit (Kurta, Pants & Dupatta) | Khaadi Red Tag 2-26-411-A-E1','Khaadi red tag mustard embroidered 3-piece suit (2-26-411-A-E1) for AED 225. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, 2-26-411-a-e1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226411ae1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226411ae1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226411ae1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226411ae1_i1','kh_226411ae1','/images/products/khaadi/khaadi-mustard-embroidered-kurta-pants-dupatta-2-26-411-a-e1-hd-1.webp','Mustard Embroidered 3-Piece Suit (Kurta, Pants & Dupatta) — Khaadi 2-26-411-A-E1',800,1200,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226411ae1_i2','kh_226411ae1','/images/products/khaadi/khaadi-mustard-embroidered-kurta-pants-dupatta-2-26-411-a-e1-hd-2.webp','Mustard Embroidered 3-Piece Suit (Kurta, Pants & Dupatta) — Khaadi 2-26-411-A-E1 (view 2)',800,1200,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ae1_xs','kh_226411ae1','KH-2-26-411-A-E1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ae1_xs_init','kh_226411ae1_xs',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ae1_s','kh_226411ae1','KH-2-26-411-A-E1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ae1_s_init','kh_226411ae1_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ae1_m','kh_226411ae1','KH-2-26-411-A-E1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ae1_m_init','kh_226411ae1_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ae1_l','kh_226411ae1','KH-2-26-411-A-E1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ae1_l_init','kh_226411ae1_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ae1_xl','kh_226411ae1','KH-2-26-411-A-E1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ae1_xl_init','kh_226411ae1_xl',1,1,'INITIAL','Khaadi red tags stock list');

-- 2-26-411-A-F1 · AED 225
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_226411af1','Blush Pink Embroidered 3-Piece Suit (Kurta, Shalwar & Dupatta)','khaadi-blush-pink-embroidered-3-piece-suit-2-26-411-a-f1','KH-2-26-411-A-F1','Khaadi red tag 3-piece embroidered blush pink suit — kurta, shalwar and dupatta. Article 2-26-411-A-F1.','Blush Pink 3-piece Khaadi suit with embroidered detailing: kurta, shalwar and dupatta.

- Article code: 2-26-411-A-F1
- Pieces: 3-Piece (kurta, shalwar and dupatta)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),22500,NULL,22500,'ACTIVE',true,false,false,'Blush Pink Embroidered 3-Piece Suit (Kurta, Shalwar & Dupatta) | Khaadi Red Tag 2-26-411-A-F1','Khaadi red tag blush pink embroidered 3-piece suit (2-26-411-A-F1) for AED 225. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, 2-26-411-a-f1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226411af1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226411af1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226411af1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226411af1_i1','kh_226411af1','/images/products/khaadi/khaadi-blush-pink-embroidered-kurta-shalwar-dupatta-2-26-411-a-f1-hd-1.webp','Blush Pink Embroidered 3-Piece Suit (Kurta, Shalwar & Dupatta) — Khaadi 2-26-411-A-F1',800,1200,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226411af1_i2','kh_226411af1','/images/products/khaadi/khaadi-blush-pink-embroidered-kurta-shalwar-dupatta-2-26-411-a-f1-hd-2.webp','Blush Pink Embroidered 3-Piece Suit (Kurta, Shalwar & Dupatta) — Khaadi 2-26-411-A-F1 (view 2)',800,1200,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411af1_xs','kh_226411af1','KH-2-26-411-A-F1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411af1_xs_init','kh_226411af1_xs',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411af1_s','kh_226411af1','KH-2-26-411-A-F1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411af1_s_init','kh_226411af1_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411af1_m','kh_226411af1','KH-2-26-411-A-F1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411af1_m_init','kh_226411af1_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411af1_l','kh_226411af1','KH-2-26-411-A-F1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411af1_l_init','kh_226411af1_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411af1_xl','kh_226411af1','KH-2-26-411-A-F1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411af1_xl_init','kh_226411af1_xl',1,1,'INITIAL','Khaadi red tags stock list');

-- 2-26-411-A-G1 · AED 225
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_226411ag1','Dusty Rose Embroidered 3-Piece Suit (Kurta, Pants & Dupatta)','khaadi-dusty-rose-embroidered-3-piece-suit-2-26-411-a-g1','KH-2-26-411-A-G1','Khaadi red tag 3-piece embroidered dusty rose suit — kurta, pants and dupatta. Article 2-26-411-A-G1.','Dusty Rose 3-piece Khaadi suit with embroidered detailing: kurta, pants and dupatta.

- Article code: 2-26-411-A-G1
- Pieces: 3-Piece (kurta, pants and dupatta)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),22500,NULL,22500,'ACTIVE',true,false,false,'Dusty Rose Embroidered 3-Piece Suit (Kurta, Pants & Dupatta) | Khaadi Red Tag 2-26-411-A-G1','Khaadi red tag dusty rose embroidered 3-piece suit (2-26-411-A-G1) for AED 225. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, 2-26-411-a-g1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226411ag1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226411ag1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226411ag1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226411ag1_i1','kh_226411ag1','/images/products/khaadi/khaadi-dusty-rose-embroidered-kurta-pants-dupatta-2-26-411-a-g1-hd-1.webp','Dusty Rose Embroidered 3-Piece Suit (Kurta, Pants & Dupatta) — Khaadi 2-26-411-A-G1',800,1200,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226411ag1_i2','kh_226411ag1','/images/products/khaadi/khaadi-dusty-rose-embroidered-kurta-pants-dupatta-2-26-411-a-g1-hd-2.webp','Dusty Rose Embroidered 3-Piece Suit (Kurta, Pants & Dupatta) — Khaadi 2-26-411-A-G1 (view 2)',800,1200,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ag1_xs','kh_226411ag1','KH-2-26-411-A-G1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ag1_xs_init','kh_226411ag1_xs',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ag1_s','kh_226411ag1','KH-2-26-411-A-G1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ag1_s_init','kh_226411ag1_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ag1_m','kh_226411ag1','KH-2-26-411-A-G1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ag1_m_init','kh_226411ag1_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ag1_l','kh_226411ag1','KH-2-26-411-A-G1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ag1_l_init','kh_226411ag1_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ag1_xl','kh_226411ag1','KH-2-26-411-A-G1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ag1_xl_init','kh_226411ag1_xl',1,1,'INITIAL','Khaadi red tags stock list');

-- 2-26-411-A-H1 · AED 225
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_226411ah1','Mauve Embroidered 3-Piece Suit (Kurta, Pants & Dupatta)','khaadi-mauve-embroidered-3-piece-suit-2-26-411-a-h1','KH-2-26-411-A-H1','Khaadi red tag 3-piece embroidered mauve suit — kurta, pants and dupatta. Article 2-26-411-A-H1.','Mauve 3-piece Khaadi suit with embroidered detailing: kurta, pants and dupatta.

- Article code: 2-26-411-A-H1
- Pieces: 3-Piece (kurta, pants and dupatta)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),22500,NULL,22500,'ACTIVE',true,false,false,'Mauve Embroidered 3-Piece Suit (Kurta, Pants & Dupatta) | Khaadi Red Tag 2-26-411-A-H1','Khaadi red tag mauve embroidered 3-piece suit (2-26-411-A-H1) for AED 225. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, 2-26-411-a-h1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226411ah1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226411ah1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226411ah1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226411ah1_i1','kh_226411ah1','/images/products/khaadi/khaadi-mauve-embroidered-kurta-pants-dupatta-2-26-411-a-h1-hd-1.webp','Mauve Embroidered 3-Piece Suit (Kurta, Pants & Dupatta) — Khaadi 2-26-411-A-H1',800,1200,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226411ah1_i2','kh_226411ah1','/images/products/khaadi/khaadi-mauve-embroidered-kurta-pants-dupatta-2-26-411-a-h1-hd-2.webp','Mauve Embroidered 3-Piece Suit (Kurta, Pants & Dupatta) — Khaadi 2-26-411-A-H1 (view 2)',800,1200,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ah1_xs','kh_226411ah1','KH-2-26-411-A-H1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ah1_xs_init','kh_226411ah1_xs',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ah1_s','kh_226411ah1','KH-2-26-411-A-H1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ah1_s_init','kh_226411ah1_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ah1_m','kh_226411ah1','KH-2-26-411-A-H1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ah1_m_init','kh_226411ah1_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ah1_l','kh_226411ah1','KH-2-26-411-A-H1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ah1_l_init','kh_226411ah1_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ah1_xl','kh_226411ah1','KH-2-26-411-A-H1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ah1_xl_init','kh_226411ah1_xl',1,1,'INITIAL','Khaadi red tags stock list');

-- 2-26-411-A-I1 · AED 210
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_226411ai1','Black Embroidered 3-Piece Suit (Kurta, Pants & Dupatta)','khaadi-black-embroidered-3-piece-suit-2-26-411-a-i1','KH-2-26-411-A-I1','Khaadi red tag 3-piece embroidered black suit — kurta, pants and dupatta. Article 2-26-411-A-I1.','Black 3-piece Khaadi suit with embroidered detailing: kurta, pants and dupatta.

- Article code: 2-26-411-A-I1
- Pieces: 3-Piece (kurta, pants and dupatta)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),21000,NULL,21000,'ACTIVE',true,false,false,'Black Embroidered 3-Piece Suit (Kurta, Pants & Dupatta) | Khaadi Red Tag 2-26-411-A-I1','Khaadi red tag black embroidered 3-piece suit (2-26-411-A-I1) for AED 210. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, 2-26-411-a-i1',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226411ai1',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226411ai1',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_226411ai1',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226411ai1_i1','kh_226411ai1','/images/products/khaadi/khaadi-black-embroidered-kurta-pants-dupatta-2-26-411-a-i1-hd-1.webp','Black Embroidered 3-Piece Suit (Kurta, Pants & Dupatta) — Khaadi 2-26-411-A-I1',800,1200,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_226411ai1_i2','kh_226411ai1','/images/products/khaadi/khaadi-black-embroidered-kurta-pants-dupatta-2-26-411-a-i1-hd-2.webp','Black Embroidered 3-Piece Suit (Kurta, Pants & Dupatta) — Khaadi 2-26-411-A-I1 (view 2)',800,1200,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ai1_xs','kh_226411ai1','KH-2-26-411-A-I1-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ai1_xs_init','kh_226411ai1_xs',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ai1_s','kh_226411ai1','KH-2-26-411-A-I1-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ai1_s_init','kh_226411ai1_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ai1_m','kh_226411ai1','KH-2-26-411-A-I1-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ai1_m_init','kh_226411ai1_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ai1_l','kh_226411ai1','KH-2-26-411-A-I1-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ai1_l_init','kh_226411ai1_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_226411ai1_xl','kh_226411ai1','KH-2-26-411-A-I1-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_226411ai1_xl_init','kh_226411ai1_xl',1,1,'INITIAL','Khaadi red tags stock list');

-- T-A11C1-26-431EA · AED 110
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_ta11c126431ea','Beige Solid 2-Piece Suit (Kurta & Pants)','khaadi-beige-solid-2-piece-suit-t-a11c1-26-431ea','KH-T-A11C1-26-431EA','Khaadi red tag 2-piece solid beige suit — kurta and pants. Article T-A11C1-26-431EA.','Beige 2-piece Khaadi suit in a clean solid finish: kurta and pants.

- Article code: T-A11C1-26-431EA
- Pieces: 2-Piece (kurta and pants)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),11000,NULL,11000,'ACTIVE',true,false,false,'Beige Solid 2-Piece Suit (Kurta & Pants) | Khaadi Red Tag T-A11C1-26-431EA','Khaadi red tag beige solid 2-piece suit (T-A11C1-26-431EA) for AED 110. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, t-a11c1-26-431ea',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11c126431ea',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11c126431ea',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11c126431ea_i1','kh_ta11c126431ea','/images/products/khaadi/khaadi-beige-solid-kurta-pants-t-a11c1-26-431ea-hd-1.webp','Beige Solid 2-Piece Suit (Kurta & Pants) — Khaadi T-A11C1-26-431EA',800,1200,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11c126431ea_i2','kh_ta11c126431ea','/images/products/khaadi/khaadi-beige-solid-kurta-pants-t-a11c1-26-431ea-hd-2.webp','Beige Solid 2-Piece Suit (Kurta & Pants) — Khaadi T-A11C1-26-431EA (view 2)',800,1200,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11c126431ea_xs','kh_ta11c126431ea','KH-T-A11C1-26-431EA-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11c126431ea_xs_init','kh_ta11c126431ea_xs',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11c126431ea_s','kh_ta11c126431ea','KH-T-A11C1-26-431EA-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11c126431ea_s_init','kh_ta11c126431ea_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11c126431ea_m','kh_ta11c126431ea','KH-T-A11C1-26-431EA-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11c126431ea_m_init','kh_ta11c126431ea_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11c126431ea_l','kh_ta11c126431ea','KH-T-A11C1-26-431EA-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11c126431ea_l_init','kh_ta11c126431ea_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11c126431ea_xl','kh_ta11c126431ea','KH-T-A11C1-26-431EA-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11c126431ea_xl_init','kh_ta11c126431ea_xl',1,1,'INITIAL','Khaadi red tags stock list');

-- T-A11C1-26-431EB · AED 110
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_ta11c126431eb','Aubergine Solid 2-Piece Suit (Kurta & Pants)','khaadi-aubergine-solid-2-piece-suit-t-a11c1-26-431eb','KH-T-A11C1-26-431EB','Khaadi red tag 2-piece solid aubergine suit — kurta and pants. Article T-A11C1-26-431EB.','Aubergine 2-piece Khaadi suit in a clean solid finish: kurta and pants.

- Article code: T-A11C1-26-431EB
- Pieces: 2-Piece (kurta and pants)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi'),11000,NULL,11000,'ACTIVE',true,false,false,'Aubergine Solid 2-Piece Suit (Kurta & Pants) | Khaadi Red Tag T-A11C1-26-431EB','Khaadi red tag aubergine solid 2-piece suit (T-A11C1-26-431EB) for AED 110. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, t-a11c1-26-431eb',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11c126431eb',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta11c126431eb',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11c126431eb_i1','kh_ta11c126431eb','/images/products/khaadi/khaadi-aubergine-solid-kurta-pants-t-a11c1-26-431eb-hd-1.webp','Aubergine Solid 2-Piece Suit (Kurta & Pants) — Khaadi T-A11C1-26-431EB',800,1200,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta11c126431eb_i2','kh_ta11c126431eb','/images/products/khaadi/khaadi-aubergine-solid-kurta-pants-t-a11c1-26-431eb-hd-2.webp','Aubergine Solid 2-Piece Suit (Kurta & Pants) — Khaadi T-A11C1-26-431EB (view 2)',800,1200,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11c126431eb_xs','kh_ta11c126431eb','KH-T-A11C1-26-431EB-XS','XS',0,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11c126431eb_s','kh_ta11c126431eb','KH-T-A11C1-26-431EB-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11c126431eb_s_init','kh_ta11c126431eb_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11c126431eb_m','kh_ta11c126431eb','KH-T-A11C1-26-431EB-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11c126431eb_m_init','kh_ta11c126431eb_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11c126431eb_l','kh_ta11c126431eb','KH-T-A11C1-26-431EB-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta11c126431eb_l_init','kh_ta11c126431eb_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta11c126431eb_xl','kh_ta11c126431eb','KH-T-A11C1-26-431EB-XL','XL',0,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));

-- T-A1G1-26-406FJ · AED 135
INSERT IGNORE INTO `Product` (`id`,`name`,`slug`,`sku`,`shortDescription`,`description`,`brandId`,`categoryId`,`regularPrice`,`salePrice`,`price`,`status`,`isNewArrival`,`isOnSale`,`isDemo`,`seoTitle`,`seoDescription`,`seoKeywords`,`createdAt`,`updatedAt`)
SELECT 'kh_ta1g126406fj','Magenta Embroidered 2-Piece Suit (Kurta & Pants)','khaadi-magenta-embroidered-2-piece-suit-t-a1g1-26-406fj','KH-T-A1G1-26-406FJ','Khaadi red tag 2-piece embroidered magenta suit — kurta and pants. Article T-A1G1-26-406FJ.','Magenta 2-piece Khaadi suit with embroidered detailing: kurta and pants.

- Article code: T-A1G1-26-406FJ
- Pieces: 2-Piece (kurta and pants)
- Sizes: Khaadi standard sizing (XS–XL)

**Red Tag:** Red tag dresses might have minor defects, any article with major defect only will be exchanged.',(SELECT `id` FROM `Brand` WHERE `slug`='khaadi'),(SELECT `id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection'),13500,NULL,13500,'ACTIVE',true,false,false,'Magenta Embroidered 2-Piece Suit (Kurta & Pants) | Khaadi Red Tag T-A1G1-26-406FJ','Khaadi red tag magenta embroidered 2-piece suit (T-A1G1-26-406FJ) for AED 135. Delivery across the UAE and worldwide from MALAKAND THREADS.','khaadi red tag, khaadi uae, t-a1g1-26-406fj',UTC_TIMESTAMP(3),UTC_TIMESTAMP(3);
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1g126406fj',`id` FROM `Category` WHERE `slug`='khaadi-embroidered-collection';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1g126406fj',`id` FROM `Category` WHERE `slug`='khaadi';
INSERT IGNORE INTO `ProductCategory` (`productId`,`categoryId`) SELECT 'kh_ta1g126406fj',`parentId` FROM `Category` WHERE `slug`='khaadi' AND `parentId` IS NOT NULL;
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1g126406fj_i1','kh_ta1g126406fj','/images/products/khaadi/khaadi-magenta-embroidered-kurta-pants-t-a1g1-26-406fj-hd-1.webp','Magenta Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi T-A1G1-26-406FJ',800,1200,0);
INSERT IGNORE INTO `ProductImage` (`id`,`productId`,`url`,`alt`,`width`,`height`,`sortOrder`) VALUES ('kh_ta1g126406fj_i2','kh_ta1g126406fj','/images/products/khaadi/khaadi-magenta-embroidered-kurta-pants-t-a1g1-26-406fj-hd-2.webp','Magenta Embroidered 2-Piece Suit (Kurta & Pants) — Khaadi T-A1G1-26-406FJ (view 2)',800,1200,1);
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1g126406fj_xs','kh_ta1g126406fj','KH-T-A1G1-26-406FJ-XS','XS',1,1,true,0,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1g126406fj_xs_init','kh_ta1g126406fj_xs',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1g126406fj_s','kh_ta1g126406fj','KH-T-A1G1-26-406FJ-S','S',1,1,true,1,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1g126406fj_s_init','kh_ta1g126406fj_s',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1g126406fj_m','kh_ta1g126406fj','KH-T-A1G1-26-406FJ-M','M',1,1,true,2,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1g126406fj_m_init','kh_ta1g126406fj_m',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1g126406fj_l','kh_ta1g126406fj','KH-T-A1G1-26-406FJ-L','L',1,1,true,3,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1g126406fj_l_init','kh_ta1g126406fj_l',1,1,'INITIAL','Khaadi red tags stock list');
INSERT IGNORE INTO `ProductVariant` (`id`,`productId`,`sku`,`size`,`stock`,`lowStockThreshold`,`isActive`,`sortOrder`,`createdAt`,`updatedAt`) VALUES ('kh_ta1g126406fj_xl','kh_ta1g126406fj','KH-T-A1G1-26-406FJ-XL','XL',1,1,true,4,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
INSERT IGNORE INTO `InventoryTransaction` (`id`,`variantId`,`change`,`stockAfter`,`reason`,`note`) VALUES ('kh_ta1g126406fj_xl_init','kh_ta1g126406fj_xl',1,1,'INITIAL','Khaadi red tags stock list');
