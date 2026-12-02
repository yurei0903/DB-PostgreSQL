SET
  search_path TO w09;

START TRANSACTION;

DROP TABLE IF EXISTS w09.characters;

CREATE TABLE characters (
  character_id UUID DEFAULT GEN_RANDOM_UUID() PRIMARY KEY, -- UUID型、自動生成
  name VARCHAR(16) NOT NULL,
  karma INTEGER DEFAULT (FLOOR(RANDOM() * 20) + 1) -- デフォルト値：1～20の整数乱数
);

INSERT INTO
  characters (name)
VALUES
  ('Alice'),
  ('Bob'),
  ('Carol');

SELECT
  *
FROM
  characters;

ROLLBACK;
