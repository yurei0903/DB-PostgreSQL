SET
  search_path TO w10;

START TRANSACTION;

UPDATE characters AS c
SET
  level = level + dl.delta_lv
FROM
  (
    SELECT
      j.job_id AS "job_id",
      COUNT(c2.character_id) AS "delta_lv"
    FROM
      jobs AS j
      LEFT JOIN characters AS c2 ON (
        j.job_id = c2.job_id AND
        c2.deleted_at IS NULL
      )
    GROUP BY
      j.job_id
  ) AS dl
WHERE
  c.job_id = dl.job_id AND
  c.deleted_at IS NULL
RETURNING
  c.character_id,
  c.name,
  c.job_id,
  c.level AS "updated_level";

ROLLBACK;
