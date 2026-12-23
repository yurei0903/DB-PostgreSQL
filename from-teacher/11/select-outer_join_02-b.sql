SET
  search_path TO w11;

SELECT
  j.job_id,
  MAX(j.name) AS "name",
  COUNT(c.character_id)
FROM
  characters AS c
  RIGHT JOIN jobs AS j ON c.job_id = j.job_id -- ◀ JOIN から RIGHT JOIN に変更
GROUP BY
  j.job_id
ORDER BY
  j.job_id;