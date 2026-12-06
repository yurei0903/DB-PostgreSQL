SET
  search_path TO w10;

SELECT
  g.guild_id,
  g.name,
  c.name AS "owner_name",
  c.level AS "owner_level"
FROM
  guilds AS g
  JOIN characters AS c ON g.owner_id = c.character_id
ORDER BY
  g.guild_id;
