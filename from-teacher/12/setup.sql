START TRANSACTION;

CREATE SCHEMA IF NOT EXISTS w12;

SET
  search_path TO w12;

DROP TABLE IF EXISTS w12.character_items;

DROP TABLE IF EXISTS w12.characters;

DROP TABLE IF EXISTS w12.items;

DROP TABLE IF EXISTS w12.jobs;

-- アイテムのマスタテーブル
CREATE TABLE items (item_id INTEGER PRIMARY KEY, name VARCHAR(32) NOT NULL UNIQUE);

INSERT INTO
  items (item_id, name)
VALUES
  (1, 'Potion'),
  (2, 'High Potion'),
  (3, 'Mega Potion'),
  (4, 'Giga Potion'),
  (5, 'Mana Potion');

-- ジョブのマスタテーブル
CREATE TABLE jobs (job_id INTEGER PRIMARY KEY, name VARCHAR(16) NOT NULL UNIQUE);

INSERT INTO
  jobs (job_id, name)
VALUES
  (1, 'Fighter'),
  (2, 'Monk'),
  (3, 'Ninja'),
  (4, 'Samurai'),
  (5, 'Priest'),
  (6, 'Wizard');

-- 第11回のキャラクタに Oscar を追加し、Zach のジョブを Ninja に設定する。
-- キャラクタのマスタテーブル
CREATE TABLE characters (
  character_id INTEGER PRIMARY KEY,
  name VARCHAR(16) NOT NULL,
  job_id INTEGER REFERENCES jobs (job_id) ON DELETE SET NULL,
  deleted_at TIMESTAMP
);

INSERT INTO
  characters (character_id, name, job_id)
VALUES
  (1, 'Marvin', 5),
  (2, 'Zach', 3),
  (3, 'Charlie', 6),
  (4, 'Tom', 1),
  (5, 'Alice', 5),
  (6, 'Oscar', 1);

-- キャラクタが所持するアイテムと数量を管理する中間テーブル
CREATE TABLE character_items (
  character_id INTEGER REFERENCES characters (character_id) ON DELETE CASCADE,
  item_id INTEGER REFERENCES items (item_id),
  qty INTEGER NOT NULL CHECK (qty >= 0),
  PRIMARY KEY (character_id, item_id)
);

INSERT INTO
  character_items (character_id, item_id, qty)
VALUES
  (1, 1, 3),
  (1, 2, 2),
  (1, 3, 1),
  (2, 3, 1),
  (4, 1, 2),
  (4, 5, 3),
  (5, 1, 2),
  (5, 2, 1),
  (5, 4, 2);

-- Zach と Alice を論理削除する。
UPDATE characters
SET
  deleted_at = '2025-12-31 07:10:00'
WHERE
  character_id IN (2, 5);

COMMIT;
