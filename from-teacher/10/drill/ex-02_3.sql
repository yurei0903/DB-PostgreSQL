SET
  search_path TO w10;

SELECT
  character_id,
  name,
  deleted_at
FROM
  characters
WHERE
  character_id NOT IN (
    SELECT
      character_id
    FROM
      guild_characters
  )
ORDER BY
  character_id;
