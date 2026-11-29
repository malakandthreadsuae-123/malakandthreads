-- Seasonal collections: Eid / Festive / Summer / Winter (season sub-categories + one homepage tile each).

INSERT IGNORE INTO `Category` (`id`, `name`, `slug`, `description`, `image`, `parentId`, `sortOrder`, `isActive`, `showInMenu`, `seoTitle`, `seoDescription`, `createdAt`, `updatedAt`)
SELECT 'cat_eid_collection', 'Eid Collection', 'eid-collection', 'Eid outfits — embellished abayas, formal suits and statement pieces for Eid in the UAE.', '/images/demo/dress-07.webp', p.`id`, 0, true, false, 'Eid Collection UAE', 'Eid outfits — embellished abayas, formal suits and statement pieces for Eid in the UAE. Prices in AED with Cash on Delivery.', UTC_TIMESTAMP(3), UTC_TIMESTAMP(3)
FROM `Category` p WHERE p.`slug` = 'seasonal-collections';

INSERT IGNORE INTO `Category` (`id`, `name`, `slug`, `description`, `image`, `parentId`, `sortOrder`, `isActive`, `showInMenu`, `seoTitle`, `seoDescription`, `createdAt`, `updatedAt`)
SELECT 'cat_summer_collection', 'Summer Collection', 'summer-collection', 'Breathable lawn and cotton pieces for UAE summers.', '/images/demo/dress-12.webp', p.`id`, 2, true, false, 'Summer Collection UAE', 'Breathable lawn and cotton pieces for UAE summers. Prices in AED with Cash on Delivery.', UTC_TIMESTAMP(3), UTC_TIMESTAMP(3)
FROM `Category` p WHERE p.`slug` = 'seasonal-collections';

INSERT IGNORE INTO `Category` (`id`, `name`, `slug`, `description`, `image`, `parentId`, `sortOrder`, `isActive`, `showInMenu`, `seoTitle`, `seoDescription`, `createdAt`, `updatedAt`)
SELECT 'cat_winter_collection', 'Winter Collection', 'winter-collection', 'Shawls and warm layers for UAE winters.', '/images/demo/shawl-02.webp', p.`id`, 3, true, false, 'Winter Collection UAE', 'Shawls and warm layers for UAE winters. Prices in AED with Cash on Delivery.', UTC_TIMESTAMP(3), UTC_TIMESTAMP(3)
FROM `Category` p WHERE p.`slug` = 'seasonal-collections';

INSERT INTO `Banner` (`id`, `placement`, `eyebrow`, `title`, `subtitle`, `imageUrl`, `imageAlt`, `ctaLabel`, `ctaHref`, `sortOrder`, `isActive`, `createdAt`, `updatedAt`)
SELECT 'banner_season_0', 'SEASONAL', 'Celebrate in style', 'Eid Collection', 'Elegant embellished pieces for Eid mornings, family visits and dinners.', '/images/demo/dress-07.webp', 'Black abaya with silver floral embellishment', 'Shop Eid', '/category/eid-collection', 0, true, UTC_TIMESTAMP(3), UTC_TIMESTAMP(3)
WHERE NOT EXISTS (SELECT 1 FROM `Banner` WHERE `placement` = 'SEASONAL' AND `title` = 'Eid Collection');

UPDATE `Banner` SET `eyebrow` = 'Celebrate in gold', `title` = 'Festive Collection', `subtitle` = 'Embellished gowns and statement ensembles for weddings and celebrations.', `imageUrl` = '/images/demo/dress-05.webp', `imageAlt` = 'Models in embellished gold festive gowns', `ctaLabel` = 'Shop Festive', `ctaHref` = '/category/party-festive-wear', `sortOrder` = 1, `updatedAt` = UTC_TIMESTAMP(3) WHERE `placement` = 'SEASONAL' AND `title` = 'Celebrate in Gold';
INSERT INTO `Banner` (`id`, `placement`, `eyebrow`, `title`, `subtitle`, `imageUrl`, `imageAlt`, `ctaLabel`, `ctaHref`, `sortOrder`, `isActive`, `createdAt`, `updatedAt`)
SELECT 'banner_season_1', 'SEASONAL', 'Celebrate in gold', 'Festive Collection', 'Embellished gowns and statement ensembles for weddings and celebrations.', '/images/demo/dress-05.webp', 'Models in embellished gold festive gowns', 'Shop Festive', '/category/party-festive-wear', 1, true, UTC_TIMESTAMP(3), UTC_TIMESTAMP(3)
WHERE NOT EXISTS (SELECT 1 FROM `Banner` WHERE `placement` = 'SEASONAL' AND `title` = 'Festive Collection');

UPDATE `Banner` SET `eyebrow` = 'Light & breezy', `title` = 'Summer Collection', `subtitle` = 'Breathable lawn and cotton pieces for UAE summers.', `imageUrl` = '/images/demo/dress-12.webp', `imageAlt` = 'Woman in a light summer dress outdoors', `ctaLabel` = 'Shop Summer', `ctaHref` = '/category/summer-collection', `sortOrder` = 2, `updatedAt` = UTC_TIMESTAMP(3) WHERE `placement` = 'SEASONAL' AND `title` = 'Summer Collection';
INSERT INTO `Banner` (`id`, `placement`, `eyebrow`, `title`, `subtitle`, `imageUrl`, `imageAlt`, `ctaLabel`, `ctaHref`, `sortOrder`, `isActive`, `createdAt`, `updatedAt`)
SELECT 'banner_season_2', 'SEASONAL', 'Light & breezy', 'Summer Collection', 'Breathable lawn and cotton pieces for UAE summers.', '/images/demo/dress-12.webp', 'Woman in a light summer dress outdoors', 'Shop Summer', '/category/summer-collection', 2, true, UTC_TIMESTAMP(3), UTC_TIMESTAMP(3)
WHERE NOT EXISTS (SELECT 1 FROM `Banner` WHERE `placement` = 'SEASONAL' AND `title` = 'Summer Collection');

UPDATE `Banner` SET `eyebrow` = 'Wrapped in warmth', `title` = 'Winter Collection', `subtitle` = 'Tartan and paisley shawls and warm layers for cool desert nights.', `imageUrl` = '/images/demo/shawl-02.webp', `imageAlt` = 'Woman wearing a tartan shawl', `ctaLabel` = 'Shop Winter', `ctaHref` = '/category/winter-collection', `sortOrder` = 3, `updatedAt` = UTC_TIMESTAMP(3) WHERE `placement` = 'SEASONAL' AND `title` = 'Wrapped in Warmth';
INSERT INTO `Banner` (`id`, `placement`, `eyebrow`, `title`, `subtitle`, `imageUrl`, `imageAlt`, `ctaLabel`, `ctaHref`, `sortOrder`, `isActive`, `createdAt`, `updatedAt`)
SELECT 'banner_season_3', 'SEASONAL', 'Wrapped in warmth', 'Winter Collection', 'Tartan and paisley shawls and warm layers for cool desert nights.', '/images/demo/shawl-02.webp', 'Woman wearing a tartan shawl', 'Shop Winter', '/category/winter-collection', 3, true, UTC_TIMESTAMP(3), UTC_TIMESTAMP(3)
WHERE NOT EXISTS (SELECT 1 FROM `Banner` WHERE `placement` = 'SEASONAL' AND `title` = 'Winter Collection');

