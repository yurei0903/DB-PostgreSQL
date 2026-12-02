SET
  search_path TO w09;

START TRANSACTION;

DROP TABLE IF EXISTS w09.characters;

DROP TABLE IF EXISTS w09.users;

DROP TABLE IF EXISTS w09.jobs;

-- テーブル定義・作成
CREATE TABLE jobs (
  job_id INTEGER PRIMARY KEY,
  name VARCHAR(16) NOT NULL,
  attack_gain INTEGER NOT NULL,
  defense_gain INTEGER NOT NULL,
  magic_gain INTEGER NOT NULL
);

CREATE TABLE users (
  user_id INTEGER PRIMARY KEY,
  name VARCHAR(16) NOT NULL,
  email VARCHAR(32) NOT NULL
);

CREATE TABLE characters (
  character_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  name VARCHAR(16) NOT NULL,
  level INTEGER NOT NULL,
  job_id INTEGER NOT NULL REFERENCES jobs (job_id), -- FK制約
  user_id INTEGER NOT NULL REFERENCES users (user_id) -- FK制約
);

-- レコード挿入
INSERT INTO
  jobs (job_id, name, attack_gain, defense_gain, magic_gain)
VALUES
  (1, 'Fighter', 3, 5, -2),
  (2, 'Monk', 4, 0, -1),
  (3, 'Ninja', 5, -1, 0),
  (4, 'Samurai', 3, 3, 2),
  (5, 'Priest', 0, -1, 4),
  (6, 'Wizard', -1, -3, 5);

INSERT INTO
  users (user_id, email, name)
VALUES
  (1, 'sarah.s@example.com', 'Sarah Smith'),
  (2, 'james.m@example.com', 'James Miller');

INSERT INTO
  characters (name, level, job_id, user_id)
VALUES
  ('Alice', 42, 5, 1),
  ('Bob', 33, 2, 2),
  ('Charlie', 33, 6, 1);

-- レコードの確認
SELECT
  *
FROM
  jobs;

SELECT
  *
FROM
  users;

SELECT
  *
FROM
  characters;

COMMIT;
