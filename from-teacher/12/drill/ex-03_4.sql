SET
  search_path TO w10;

START TRANSACTION;

TRUNCATE TABLE gold_transfers;

-- サブクエリを用いたレコードの挿入
INSERT INTO
  gold_transfers (from_character_id, to_character_id, amount)
SELECT
  NULL,
  character_id,
  level * 1000
FROM
  characters AS c
  JOIN jobs AS j ON c.job_id = j.job_id
WHERE
  c.deleted_at IS NULL AND
  j.name IN ('Priest', 'Wizard');

-- 確認
SELECT
  LEFT(gt.transfer_id::TEXT, 8) AS "id",
  COALESCE(fc.name, '_SYS_') AS "from",
  COALESCE(tc.name, '_SYS_') AS "to",
  TO_CHAR(amount, '999,999') AS "amount",
  gt.transferred_at
FROM
  gold_transfers AS gt
  LEFT JOIN characters AS fc ON gt.from_character_id = fc.character_id
  LEFT JOIN characters AS tc ON gt.to_character_id = tc.character_id
ORDER BY
  gt.to_character_id;

ROLLBACK;
