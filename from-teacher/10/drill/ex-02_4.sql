SET
  search_path TO w10;

SELECT
  character_id,
  name,
  job_id,
  deleted_at
FROM
  characters
WHERE
  job_id IN (
    SELECT
      job_id
    FROM
      jobs
    WHERE
      name IN ('Wizard', 'Priest')
  ) AND
  deleted_at IS NULL
ORDER BY
  character_id;
