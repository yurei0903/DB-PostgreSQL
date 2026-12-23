SET
  search_path TO w10;

START TRANSACTION;

TRUNCATE TABLE gold_transfers;

INSERT INTO
  gold_transfers (from_character_id, to_character_id, amount)
VALUES
  (NULL, 1, 15000), -- Marvin ギルドオーナー（所有者）
  (NULL, 6, 5000), -- Alice
  (NULL, 7, 5000), -- Trudy
  (NULL, 12, 5000) -- Dave
;

ROLLBACK;
