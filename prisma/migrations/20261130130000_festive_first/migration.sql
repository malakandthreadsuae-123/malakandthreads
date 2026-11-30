-- Homepage seasonal list: Festive Collection first, then Eid Collection.
UPDATE `Banner` SET `sortOrder` = 0, `updatedAt` = UTC_TIMESTAMP(3) WHERE `placement` = 'SEASONAL' AND `title` = 'Festive Collection';
UPDATE `Banner` SET `sortOrder` = 1, `updatedAt` = UTC_TIMESTAMP(3) WHERE `placement` = 'SEASONAL' AND `title` = 'Eid Collection';
