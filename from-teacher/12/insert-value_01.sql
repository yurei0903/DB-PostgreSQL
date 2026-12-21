SET
  search_path TO w10;

START TRANSACTION;

-- レコードの全削除（念のため）
TRUNCATE TABLE gold_transfers;

-- リテラル挿入（VALUES句を用いた挿入）
INSERT INTO
  gold_transfers (from_character_id, to_character_id, amount, transferred_at)
VALUES
  (6, 8, 1600, '2025-12-28 10:22'),
  (18, 12, 28000, '2025-12-30 01:43'),
  (NULL, 14, 10000, '2026-01-01 00:01');

-- 確認
SELECT
  LEFT(transfer_id::TEXT, 8) AS "id",
  COALESCE(from_character_id::TEXT, 'NULL') AS "from",
  COALESCE(to_character_id::TEXT, 'NULL') AS "to",
  TO_CHAR(amount, '999,999') AS "amount",
  transferred_at
FROM
  gold_transfers
ORDER BY
  to_character_id;

-- ロールバックによる処理の取り消し
ROLLBACK;
