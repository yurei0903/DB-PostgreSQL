SET
  search_path TO w10;

START TRANSACTION;

TRUNCATE TABLE gold_transfers;

-- サブクエリを用いたレコードの挿入
INSERT INTO
  gold_transfers (from_character_id, to_character_id, amount)
SELECT
  NULL,
  c.character_id,
  CASE
    WHEN g.owner_id = c.character_id THEN 15000
    ELSE 5000
  END
FROM
  guild_characters AS gc
  JOIN characters AS c ON gc.character_id = c.character_id
  JOIN guilds AS g ON gc.guild_id = g.guild_id
WHERE
  g.name = 'Yamato' AND
  c.deleted_at IS NULL;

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
