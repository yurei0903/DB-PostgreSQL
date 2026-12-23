SET
  search_path TO w11;

SELECT
  j.job_id,
  MAX(j.name) AS "name",
  COUNT(*)
FROM
  characters AS c
  JOIN jobs AS j ON c.job_id = j.job_id
GROUP BY
  j.job_id
ORDER BY
  j.job_id;