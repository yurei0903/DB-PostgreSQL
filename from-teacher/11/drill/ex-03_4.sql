SET
  search_path TO w11;

SELECT
  i.item_id,
  MAX(i.name) AS "name",
  COUNT(ci.character_id) AS "holder_count"
FROM
  items AS i
  LEFT JOIN character_items AS ci ON i.item_id = ci.item_id AND
  ci.qty > 0
GROUP BY
  i.item_id
ORDER BY
  i.item_id;