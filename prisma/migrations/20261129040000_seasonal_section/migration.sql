-- Homepage: show "Seasonal Collections" straight after the brand hero, with a third (summer) tile.
UPDATE `HomepageSection` SET `isEnabled` = true, `sortOrder` = 1, `subtitle` = COALESCE(`subtitle`, 'Dressed for every season in the UAE') WHERE `key` = 'seasonal';

INSERT INTO `Banner` (`id`, `placement`, `eyebrow`, `title`, `subtitle`, `imageUrl`, `imageAlt`, `ctaLabel`, `ctaHref`, `sortOrder`, `isActive`, `createdAt`, `updatedAt`)
SELECT 'banner_seasonal_summer', 'SEASONAL', 'Light & Breezy', 'Summer Collection', 'Breathable lawn and cotton pieces for UAE summers.', '/images/demo/dress-08.webp', 'Woman in a light summer outfit', 'Shop Summer', '/category/seasonal-collections', 2, true, UTC_TIMESTAMP(3), UTC_TIMESTAMP(3)
WHERE NOT EXISTS (SELECT 1 FROM `Banner` WHERE `placement` = 'SEASONAL' AND `title` = 'Summer Collection');
