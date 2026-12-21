SET
  search_path TO w10;

START TRANSACTION;

-- 現在値の確認
SELECT
  *
FROM
  jobs
WHERE
  job_id = 4;

-- 更新処理 (更新後の値の確認)
UPDATE jobs
SET
  attack_gain = 5,
  defense_gain = 4
WHERE
  job_id = 4
RETURNING
  *;

ROLLBACK;
