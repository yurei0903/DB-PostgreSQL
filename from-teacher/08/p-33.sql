-- (33) 解答例と実行結果の確認
START TRANSACTION;

-- 解答例
UPDATE exam1.users
SET
  ot_hours = ot_hours + 2
WHERE
  dept = 'Production'
RETURNING
  id,
  name,
  ot_hours;

ROLLBACK;
