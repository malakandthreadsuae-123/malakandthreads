-- Century Express courier API: booking + tracking fields on the existing Shipment table.
ALTER TABLE `Shipment`
  ADD COLUMN `provider` VARCHAR(40) NULL,
  ADD COLUMN `providerEnv` VARCHAR(10) NULL,
  ADD COLUMN `bookingStatus` ENUM('REQUESTING', 'BOOKED', 'FAILED', 'UNCERTAIN') NULL,
  ADD COLUMN `consignmentNumber` VARCHAR(40) NULL,
  ADD COLUMN `bookingPayload` JSON NULL,
  ADD COLUMN `bookingRequestedAt` DATETIME(3) NULL,
  ADD COLUMN `bookedAt` DATETIME(3) NULL,
  ADD COLUMN `bookingAttempts` INTEGER NOT NULL DEFAULT 0,
  ADD COLUMN `courierStatus` VARCHAR(80) NULL,
  ADD COLUMN `courierStatusRemark` VARCHAR(500) NULL,
  ADD COLUMN `trackingData` JSON NULL,
  ADD COLUMN `lastTrackedAt` DATETIME(3) NULL,
  ADD COLUMN `lastError` VARCHAR(500) NULL,
  ADD COLUMN `lastErrorAt` DATETIME(3) NULL;

CREATE UNIQUE INDEX `Shipment_consignmentNumber_key` ON `Shipment`(`consignmentNumber`);
CREATE INDEX `Shipment_provider_bookingStatus_idx` ON `Shipment`(`provider`, `bookingStatus`);
CREATE INDEX `Shipment_courierStatus_idx` ON `Shipment`(`courierStatus`);
