SET
  search_path TO w10;

SELECT
  item_id,
  name,
  weight_kg,
  description
FROM
  items
WHERE
  weight_kg = (
    SELECT
      MAX(weight_kg)
    FROM
      items
  );
