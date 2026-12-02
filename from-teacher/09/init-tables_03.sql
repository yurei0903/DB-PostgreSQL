SET
  search_path TO w09;

START TRANSACTION;

DROP TABLE IF EXISTS w09.characters;

-- キャラクタテーブルの作成
CREATE TABLE characters (
  character_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY, -- 自動採番
  name VARCHAR(16) NOT NULL
);

-- レコードの追加
INSERT INTO
  characters (name) -- character_id を省略
VALUES
  ('Alice'),
  ('Bob');

-- テーブルの確認 1
SELECT
  *
FROM
  characters;

-- レコードの全件削除
DELETE FROM characters;

-- レコードの再挿入
INSERT INTO
  characters (name)
VALUES
  ('Alice'),
  ('Bob'),
  ('Carol');

-- テーブルの確認 2
SELECT
  *
FROM
  characters;

ROLLBACK;