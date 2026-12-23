SET
  search_path TO w11;

SELECT
  c.character_id,
  c.name,
  COALESCE(j.name, '---') AS "job"
FROM
  jobs AS j
  RIGHT JOIN characters AS c ON c.job_id = j.job_id
ORDER BY
  c.character_id;