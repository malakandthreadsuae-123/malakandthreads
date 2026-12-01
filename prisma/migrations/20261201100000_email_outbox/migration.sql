-- Email outbox: link emails to orders, prevent duplicate notifications (unique dedupeKey),
-- keep the message body until delivered so failed emails can be retried.
ALTER TABLE `EmailLog`
  ADD COLUMN `orderId` VARCHAR(191) NULL,
  ADD COLUMN `dedupeKey` VARCHAR(160) NULL,
  ADD COLUMN `attempts` INTEGER NOT NULL DEFAULT 0,
  ADD COLUMN `html` MEDIUMTEXT NULL,
  ADD COLUMN `text` MEDIUMTEXT NULL,
  ADD COLUMN `sentAt` DATETIME(3) NULL,
  ADD COLUMN `updatedAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3);

CREATE UNIQUE INDEX `EmailLog_dedupeKey_key` ON `EmailLog`(`dedupeKey`);
CREATE INDEX `EmailLog_orderId_createdAt_idx` ON `EmailLog`(`orderId`, `createdAt`);
CREATE INDEX `EmailLog_status_updatedAt_idx` ON `EmailLog`(`status`, `updatedAt`);
