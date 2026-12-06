SET
  search_path TO w10;

SELECT
  j.job_id,
  MAX(j.name) AS "job",
  COUNT(*)
FROM
  characters AS c
  JOIN jobs AS j ON c.job_id = j.job_id
WHERE
  c.deleted_at IS NULL
GROUP BY
  j.job_id
ORDER BY
  j.job_id;
