SET
  search_path TO w12;

-- ジョブを基準にキャラを列挙 (論理削除済みキャラを含めない)
-- NG な SQL の例
SELECT
  j.job_id,
  j.name AS "job",
  c.name,
  CASE
    WHEN c.deleted_at IS NULL THEN ''
    ELSE 'YES'
  END AS "is_deleted"
FROM
  jobs AS j
  LEFT JOIN characters AS c ON j.job_id = c.job_id
WHERE
  c.deleted_at IS NULL -- ◀ WHERE句で論理削除されていないキャラだけを選択
ORDER BY
  j.job_id,
  c.character_id;

-- ジョブを基準にキャラ人数を集計 (論理削除済みキャラを含めない)
-- NG な SQL の例
SELECT
  j.job_id,
  MAX(j.name) AS "job",
  COUNT(c.character_id)
FROM
  jobs AS j
  LEFT JOIN characters AS c ON j.job_id = c.job_id
WHERE
  c.deleted_at IS NULL -- ◀ WHERE句で論理削除されていないキャラだけを選択
GROUP BY
  j.job_id
ORDER BY
  j.job_id;
