-- Identify a parcel route endpoint
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.depots (id TEXT PRIMARY KEY, parent TEXT);

INSERT INTO unishop.depots VALUES ('Port', 'City'), ('City', 'Local'), ('Local', 'Door'), ('Door', NULL);

SELECT id
FROM unishop.depots
WHERE parent IS NULL;

SELECT id
FROM unishop.depots
WHERE parent = 'Door';
