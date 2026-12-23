SET
  search_path TO w11;

SELECT
  c.character_id,
  c.name,
  i.name,
  ci.qty
FROM
  characters AS c
  LEFT JOIN character_items AS ci ON c.character_id = ci.character_id
  LEFT JOIN items AS i ON ci.item_id = i.item_id
ORDER BY
  c.character_id,
  ci.item_id;