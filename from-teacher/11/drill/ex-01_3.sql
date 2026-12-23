SET
  search_path TO w11;

SELECT
  character_id,
  name,
  COALESCE(
    (
      SELECT
        name
      FROM
        jobs AS n
      WHERE
        n.job_id = c.job_id
    ),
    '---'
  ) AS "job"
FROM
  characters AS c
ORDER BY
  character_id;