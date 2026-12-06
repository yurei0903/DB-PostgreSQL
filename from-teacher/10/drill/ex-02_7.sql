SET
  search_path TO w10;

SELECT
  character_id,
  name,
  (
    SELECT
      COUNT(*)
    FROM
      character_items AS ci
    WHERE
      character_id = characters.character_id
  ) AS item_kinds
FROM
  characters
ORDER BY
  character_id;
