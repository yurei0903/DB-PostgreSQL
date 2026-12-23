SET
  search_path TO w10;

SELECT
  j.job_id,
  j.name AS "job",
  c.character_id,
  c.name,
  c.level
FROM
  characters AS c
  JOIN jobs AS j ON c.job_id = j.job_id
WHERE
  level = (
    SELECT
      MAX(level)
    FROM
      characters
    GROUP BY
      job_id
    HAVING
      job_id = c.job_id
  )
ORDER BY
  j.job_id,
  c.character_id;