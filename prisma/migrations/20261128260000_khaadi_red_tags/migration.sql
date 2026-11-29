-- Brand notice (shown on the brand page and its products) + owner's Khaadi red-tag wording.
ALTER TABLE `Brand` ADD COLUMN `notice` VARCHAR(500) NULL;

UPDATE `Brand` SET `name` = 'Khaadi (Red Tags)', `notice` = 'Red tag dresses might have minor defects, any article with major defect only will be exchanged.',
  `heroTagline` = COALESCE(`heroTagline`, 'Red tag dresses might have minor defects, any article with major defect only will be exchanged.')
WHERE `slug` = 'khaadi';

-- Returns Policy: red tag rule (only if not already there).
UPDATE `Page` SET `content` = REPLACE(`content`, '- Damaged, faulty or incorrect items will always be accepted — please contact us within 48 hours of delivery with photos.\n\n## How to request a return', '- Damaged, faulty or incorrect items will always be accepted — please contact us within 48 hours of delivery with photos.\n\n## Red tag items\n\nRed tag dresses might have minor defects, any article with major defect only will be exchanged.\n\n## How to request a return')
WHERE `slug` = 'returns-policy' AND `content` NOT LIKE '%## Red tag items%';
