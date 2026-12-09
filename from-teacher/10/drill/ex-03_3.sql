SET
  search_path TO w10;

SELECT
  c.character_id,
  c.name,
  ci.item_id,
  ci.qty
FROM
  character_items AS ci
  JOIN characters AS c ON ci.character_id = c.character_id
ORDER BY
  c.character_id,
  ci.item_id;
