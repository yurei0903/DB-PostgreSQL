SET
    search_path TO w03;

-- トランザクションの開始
START TRANSACTION;

INSERT INTO
    users (id, name, age)
VALUES
    (3, 'Carol', 18);

-- テーブルの状態を確認 👉 Carol のレコードが存在する
SELECT
    *
FROM
    users
ORDER BY
    id;

-- 明示的にロールバックを実行
ROLLBACK;

-- テーブルの状態を確認 👉 Carol のレコードが存在しない
SELECT
    *
FROM
    users
ORDER BY
    id;