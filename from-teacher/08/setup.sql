START TRANSACTION;

-- 検証用。exam1 と、その中のオブジェクトや依存するオブジェクトを削除します。
DROP SCHEMA IF EXISTS exam1 CASCADE;

CREATE SCHEMA exam1;

CREATE TABLE exam1.users (
  id INTEGER PRIMARY KEY,
  name VARCHAR(16) NOT NULL,
  dept VARCHAR(16),
  height DECIMAL(4, 1),
  birthday DATE,
  ot_hours INTEGER
);

-- 残業時間の 0 は残業なし、NULL は未記録を表します。
INSERT INTO
  exam1.users (id, name, dept, height, birthday, ot_hours)
VALUES
  (1, 'Alice', 'Sales', 162.3, DATE '1998-03-12', 18),
  (2, 'Bob', 'Production', 181.9, DATE '1989-07-08', 32),
  (3, 'Charlie', 'R&D', 179.2, DATE '1995-10-22', 27),
  (4, 'Dora', 'Marketing', 175.5, NULL, 0),
  (5, 'Ellen', NULL, 175.7, DATE '1990-04-01', 5),
  (6, 'Eve', 'Production', NULL, DATE '1999-03-31', 29),
  (7, 'Frank', 'Sales', 175.7, DATE '1985-09-04', 32),
  (8, 'Gyaos', 'Sales', 185.8, DATE '1991-08-27', NULL);

COMMIT;
