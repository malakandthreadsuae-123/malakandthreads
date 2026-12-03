-- Khaadi Khaas products no longer appear in Party & Festive Wear (the homepage "Festive Collection").
-- They stay in Khaadi Khaas, its own Festive Collection, Branded Collections and Women's Dresses.
DELETE pc FROM `ProductCategory` pc
JOIN `Category` c ON c.`id` = pc.`categoryId` AND c.`slug` = 'party-festive-wear'
WHERE pc.`productId` LIKE 'kk\_%';
