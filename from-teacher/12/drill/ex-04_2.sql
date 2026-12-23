SET
  search_path TO w10;

START TRANSACTION;

-- 確認: High Mana Potion を所持するキャラ
SELECT
  c.character_id,
  c.name AS "character",
  i.item_id,
  i.name AS "item",
  ci.qty
FROM
  characters AS c
  JOIN character_items AS ci ON c.character_id = ci.character_id
  JOIN items AS i ON i.item_id = ci.item_id
WHERE
  c.deleted_at IS NULL AND
  ci.qty > 0 AND
  i.name = 'High Mana Potion'
ORDER BY
  c.character_id,
  i.item_id;

-- 確認: 現在レベル
SELECT
  c.character_id,
  c.name,
  c.level
FROM
  items AS i
  JOIN character_items AS ci ON i.item_id = ci.item_id
  JOIN characters AS c ON ci.character_id = c.character_id
WHERE
  c.deleted_at IS NULL AND
  ci.qty > 0 AND
  i.name = 'High Mana Potion'
ORDER BY
  c.character_id;

-- 更新処理 (様々な別解が考えられます)
UPDATE characters
SET
  level = level + 2
WHERE
  deleted_at IS NULL AND
  character_id IN (
    SELECT
      ci.character_id
    FROM
      items AS i
      JOIN character_items AS ci ON i.item_id = ci.item_id
    WHERE
      ci.qty > 0 AND
      i.name = 'High Mana Potion'
  )
RETURNING
  character_id,
  name,
  level AS "updated_level";

ROLLBACK;
