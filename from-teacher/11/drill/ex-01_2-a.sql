SET
  search_path TO w11;

SELECT
  job_id,
  name,
  (
    SELECT
      COUNT(*)
    FROM
      characters
    WHERE
      characters.job_id = jobs.job_id
  ) AS "count"
FROM
  jobs
ORDER BY
  job_id;