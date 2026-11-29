-- Worldwide delivery: international delivery addresses, "fee to be confirmed" flag and pay-after-confirmation method.
ALTER TABLE `Order`
  ADD COLUMN `country` VARCHAR(2) NOT NULL DEFAULT 'AE',
  ADD COLUMN `region` VARCHAR(120) NULL,
  ADD COLUMN `postalCode` VARCHAR(20) NULL,
  ADD COLUMN `shippingPending` BOOLEAN NOT NULL DEFAULT false,
  MODIFY `emirate` ENUM('ABU_DHABI', 'DUBAI', 'SHARJAH', 'AJMAN', 'UMM_AL_QUWAIN', 'RAS_AL_KHAIMAH', 'FUJAIRAH') NULL,
  MODIFY `paymentMethod` ENUM('COD', 'STRIPE', 'INVOICE') NOT NULL;

ALTER TABLE `Payment` MODIFY `provider` ENUM('COD', 'STRIPE', 'INVOICE') NOT NULL;
