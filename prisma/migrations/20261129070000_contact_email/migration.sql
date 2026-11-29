-- New public contact email for MALAKAND THREADS.
UPDATE `Page` SET `content` = REPLACE(`content`, 'malakantradesuae@gmail.com', 'contact@malakandthreadsuae.com') WHERE `content` LIKE '%malakantradesuae@gmail.com%';
UPDATE `Page` SET `seoDescription` = REPLACE(`seoDescription`, 'malakantradesuae@gmail.com', 'contact@malakandthreadsuae.com') WHERE `seoDescription` LIKE '%malakantradesuae@gmail.com%';
UPDATE `WebsiteSetting` SET `value` = JSON_QUOTE('contact@malakandthreadsuae.com') WHERE `key` = 'contactEmail' AND JSON_UNQUOTE(`value`) = 'malakantradesuae@gmail.com';
