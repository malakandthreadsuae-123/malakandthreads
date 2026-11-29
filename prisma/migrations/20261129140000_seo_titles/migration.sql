-- SEO: distinct title for the Khaadi category page (it duplicated the Khaadi brand page title).
UPDATE `Category`
SET `seoTitle` = 'Khaadi Printed & Embroidered Collections',
    `seoDescription` = 'Shop Khaadi (Red Tags) printed and embroidered collections at MALAKAND THREADS. Prices in AED, Cash on Delivery in the UAE and worldwide delivery.'
WHERE `slug` = 'khaadi' AND `seoTitle` = 'Khaadi Collection UAE';
