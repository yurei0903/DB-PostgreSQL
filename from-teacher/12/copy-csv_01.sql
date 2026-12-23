SET
  search_path TO w10;

COPY (
  SELECT
    *
  FROM
    characters
  ORDER BY
    character_id
) TO '/tmp/characters.csv'
WITH
  (FORMAT csv, HEADER TRUE, ENCODING 'UTF8');
