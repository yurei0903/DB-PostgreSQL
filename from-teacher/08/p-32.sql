-- (32) 解答例と実行結果の確認
START TRANSACTION;

-- 解答例
INSERT INTO
  exam1.users (name, id)
VALUES
  ('Hana', 9),
  ('Ian', 10);

-- 挿入後の対象レコードを確認
SELECT
  id,
  name,
  dept,
  height,
  birthday,
  ot_hours
FROM
  exam1.users
WHERE
  id IN (9, 10)
ORDER BY
  id;

ROLLBACK;
