-- Rename "Abayas & Kaftans" to "Abayas (Coming Soon)" (URL /category/abayas-kaftans unchanged).
UPDATE `Category`
SET `name` = 'Abayas (Coming Soon)',
    `description` = 'Elegant abayas with refined detailing — coming soon to MALAKAND THREADS.',
    `seoTitle` = 'Abayas Online in the UAE — Coming Soon',
    `seoDescription` = 'Elegant abayas are coming soon to MALAKAND THREADS in the UAE. Message us on WhatsApp to ask about available pieces.'
WHERE `slug` = 'abayas-kaftans';
