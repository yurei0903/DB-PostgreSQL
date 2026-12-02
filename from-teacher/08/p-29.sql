-- (29) 解答例
SELECT
  id,
  COALESCE(ot_hours || '時間', '未記録') AS "残業時間"
FROM
  exam1.users
ORDER BY
  id;
