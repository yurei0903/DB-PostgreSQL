SET
  search_path TO w10;

SELECT
  item_id,
  character_id,
  qty
FROM
  character_items
ORDER BY
  item_id,
  character_id;
