-- Hide Seasonal Collections from the navigation bar (it stays in the footer and the homepage season section).
UPDATE `Category` SET `showInMenu` = false WHERE `slug` = 'seasonal-collections';
