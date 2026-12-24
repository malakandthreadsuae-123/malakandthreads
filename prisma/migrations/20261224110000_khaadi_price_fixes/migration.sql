-- Correct AED prices for 4 Khaadi winter articles whose price sits on the next page of khaadi 123.pdf.
-- T-A11H1-26-423EJ has no price in the supplier PDF (cut off at Grand Total): hidden until a price is confirmed.
UPDATE `Product` SET `regularPrice`=7900,`price`=7900,`seoDescription`=REPLACE(`seoDescription`,'for AED 85.','for AED 79.') WHERE `id`='kh_126421ad2';
UPDATE `Product` SET `regularPrice`=9900,`price`=9900,`seoDescription`=REPLACE(`seoDescription`,'for AED 129.','for AED 99.') WHERE `id`='kh_126450ad1';
UPDATE `Product` SET `regularPrice`=12900,`price`=12900,`seoDescription`=REPLACE(`seoDescription`,'for AED 109.','for AED 129.') WHERE `id`='kh_626409aj2';
UPDATE `Product` SET `regularPrice`=10900,`price`=10900,`seoDescription`=REPLACE(`seoDescription`,'for AED 89.','for AED 109.') WHERE `id`='kh_ta11h126422ej';
UPDATE `Product` SET `status`='DRAFT' WHERE `id`='kh_ta11h126423ej';
