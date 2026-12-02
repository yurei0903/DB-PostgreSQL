-- (28) 解答例
SELECT
  id,
  name,
  birthday
FROM
  exam1.users
ORDER BY
  DATE_PART('month', birthday) ASC NULLS FIRST,
  DATE_PART('year', birthday) DESC,
  name ASC;
