-- Homepage "Seasonal Collections": Khaadi Khaas first, then Festive, Eid, Summer, Winter.
UPDATE `Banner` SET `sortOrder` = `sortOrder` + 1, `updatedAt` = UTC_TIMESTAMP(3)
WHERE `placement` = 'SEASONAL' AND `title` IN ('Festive Collection','Eid Collection','Summer Collection','Winter Collection')
  AND NOT EXISTS (SELECT 1 FROM (SELECT 1 FROM `Banner` WHERE `id` = 'banner_season_khaadi_khaas') x);

INSERT IGNORE INTO `Banner` (`id`,`placement`,`eyebrow`,`title`,`subtitle`,`imageUrl`,`imageAlt`,`ctaLabel`,`ctaHref`,`sortOrder`,`isActive`,`createdAt`,`updatedAt`)
VALUES ('banner_season_khaadi_khaas','SEASONAL','Festive formals','Khaadi Khaas','Embroidered festive suits from Khaadi Khaas — kurta, pants and dupatta for weddings and celebrations.','/images/products/khaadi-khaas/khaadi-khaas-black-white-festive-2-piece-suit-5-26-402-e-j1-hd-1.webp','Khaadi Khaas black and white embroidered festive suit','Shop Khaadi Khaas','/brands/khaadi-khaas',0,true,UTC_TIMESTAMP(3),UTC_TIMESTAMP(3));
