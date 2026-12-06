SET
  search_path TO w10;

SELECT
  c.character_id,
  c.name,
  c.level,
  j.job_id,
  j.name,
  j.attack_gain
FROM
  characters AS c
  JOIN jobs AS j ON c.job_id = j.job_id;
