-- (30) 解答例
SELECT
  id,
  name,
  dept,
  CASE
    WHEN dept IN ('Sales', 'R&D') THEN 'A班'
    WHEN dept IN ('Production', 'Marketing') THEN 'B班'
    ELSE '未割当'
  END AS "担当班"
FROM
  exam1.users
ORDER BY
  id;
