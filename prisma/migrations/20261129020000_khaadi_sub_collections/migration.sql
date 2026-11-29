-- Khaadi sub-collections: Branded Collections > Khaadi > Printed Collection / Embroidered Collection.
-- The brand page shows the children of the category whose slug matches the brand slug as tabs.
INSERT IGNORE INTO `Category` (`id`, `name`, `slug`, `description`, `parentId`, `sortOrder`, `isActive`, `showInMenu`, `seoTitle`, `seoDescription`, `createdAt`, `updatedAt`)
SELECT 'cat_khaadi', 'Khaadi', 'khaadi', 'Khaadi (Red Tags) pieces available from MALAKAND THREADS in the UAE.', p.`id`, 0, true, false,
       'Khaadi Collection UAE', 'Shop Khaadi (Red Tags) printed and embroidered collections at MALAKAND THREADS in the UAE. Prices in AED with Cash on Delivery.', UTC_TIMESTAMP(3), UTC_TIMESTAMP(3)
FROM `Category` p WHERE p.`slug` = 'branded-collections';

INSERT IGNORE INTO `Category` (`id`, `name`, `slug`, `description`, `parentId`, `sortOrder`, `isActive`, `showInMenu`, `seoTitle`, `seoDescription`, `createdAt`, `updatedAt`)
SELECT 'cat_khaadi_printed', 'Printed Collection', 'khaadi-printed-collection', 'Khaadi (Red Tags) printed pieces.', k.`id`, 0, true, false,
       'Khaadi Printed Collection UAE', 'Shop the Khaadi (Red Tags) printed collection at MALAKAND THREADS in the UAE. Prices in AED with Cash on Delivery.', UTC_TIMESTAMP(3), UTC_TIMESTAMP(3)
FROM `Category` k WHERE k.`slug` = 'khaadi';

INSERT IGNORE INTO `Category` (`id`, `name`, `slug`, `description`, `parentId`, `sortOrder`, `isActive`, `showInMenu`, `seoTitle`, `seoDescription`, `createdAt`, `updatedAt`)
SELECT 'cat_khaadi_embroidered', 'Embroidered Collection', 'khaadi-embroidered-collection', 'Khaadi (Red Tags) embroidered pieces.', k.`id`, 1, true, false,
       'Khaadi Embroidered Collection UAE', 'Shop the Khaadi (Red Tags) embroidered collection at MALAKAND THREADS in the UAE. Prices in AED with Cash on Delivery.', UTC_TIMESTAMP(3), UTC_TIMESTAMP(3)
FROM `Category` k WHERE k.`slug` = 'khaadi';
