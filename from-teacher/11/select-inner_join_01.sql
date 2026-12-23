SET
  search_path TO w11;

SELECT
  c.character_id,
  c.name,
  j.name AS "job"
FROM
  characters AS c
  JOIN jobs AS j ON c.job_id = j.job_id
ORDER BY
  c.character_id;