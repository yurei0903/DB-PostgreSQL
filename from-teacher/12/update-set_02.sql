SET
  search_path TO w10;

START TRANSACTION;

SELECT
  *
FROM
  jobs
WHERE
  job_id IN (3, 4);

UPDATE jobs
SET
  attack_gain = attack_gain + 1, -- ◀ 変更
  defense_gain = 8 - attack_gain - magic_gain -- ◀ 変更
WHERE
  job_id IN (3, 4) -- ◀ 変更
RETURNING
  *;

ROLLBACK;
