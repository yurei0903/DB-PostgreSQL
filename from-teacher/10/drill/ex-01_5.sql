SET
  search_path TO w10;

SELECT
  item_id,
  SUM(qty) AS "所持総数"
FROM
  character_items
GROUP BY
  item_id
HAVING
  SUM(qty) >= 6
ORDER BY
  item_id;
