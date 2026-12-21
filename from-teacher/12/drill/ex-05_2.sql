SET
  search_path TO w10;

START TRANSACTION;

-- 更新処理
UPDATE characters AS c
SET
  level = c.level + 2
FROM
  character_items AS ci
  JOIN items AS i ON i.item_id = ci.item_id
WHERE
  ci.character_id = c.character_id AND
  c.deleted_at IS NULL AND
  ci.qty > 0 AND
  i.name = 'High Mana Potion'
RETURNING
  c.character_id,
  c.name,
  c.level AS "updated_level";

ROLLBACK;
