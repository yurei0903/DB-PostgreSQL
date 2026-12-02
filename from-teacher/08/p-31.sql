-- (31) 解答例
SELECT
  SUM(ot_hours) AS "残業時間の合計",
  ROUND(AVG(ot_hours), 1) AS "平均残業時間",
  SUM(ot_hours) - COUNT(*) * 20 AS "目安との差"
FROM
  exam1.users
WHERE
  ot_hours IS NOT NULL;
