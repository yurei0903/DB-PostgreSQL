SET
  search_path TO w11;

SELECT
  c.character_id,
  c.name,
  j.job_id,
  j.name AS "job"
FROM
  characters AS c
  CROSS JOIN jobs AS j
ORDER BY
  c.character_id,
  j.job_id;
