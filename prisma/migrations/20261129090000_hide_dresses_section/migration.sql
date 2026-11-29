-- Homepage: remove the "Women's Dresses" spotlight section (owner request).
UPDATE `HomepageSection` SET `isEnabled` = false WHERE `key` = 'dresses';
