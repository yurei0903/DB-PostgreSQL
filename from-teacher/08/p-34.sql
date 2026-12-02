-- (34) 解答例
SELECT
  CASE
    WHEN GROUPING(dept) = 1 THEN 'Total'
    ELSE COALESCE(dept, 'Unassigned')
  END AS "dept",
  COUNT(*) AS "人数"
FROM
  exam1.users
GROUP BY
  ROLLUP (dept)
HAVING
  COUNT(*) >= 2 OR
  dept IS NULL;
