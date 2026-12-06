SET
  search_path TO w10;

SELECT
  guild_id,
  name,
  (
    SELECT
      name
    FROM
      characters
    WHERE
      character_id = guilds.owner_id
  ) AS "owner_name",
  (
    SELECT
      level
    FROM
      characters
    WHERE
      character_id = guilds.owner_id
  ) AS "owner_level"
FROM
  guilds
ORDER BY
  guild_id;
