SET
  search_path TO w11;

SELECT
  character_id,
  name,
  (
    SELECT
      name
    FROM
      jobs
    WHERE
      jobs.job_id = characters.job_id
  ) AS "job" -- SELECT句でサブクエリを利用
FROM
  characters
ORDER BY
  character_id;