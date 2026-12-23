SET
  search_path TO w10;

START TRANSACTION;

-- 確認: 現在価格と所持するキャラ人数
SELECT
  i.item_id,
  MAX(i.name) AS "item",
  MAX(i.price) AS "price",
  COUNT(c.character_id) AS "holder_count"
FROM
  items AS i
  LEFT JOIN character_items AS ci ON (
    i.item_id = ci.item_id AND
    ci.qty > 0
  )
  LEFT JOIN characters AS c ON (
    c.character_id = ci.character_id AND
    c.deleted_at IS NULL
  )
GROUP BY
  i.item_id
ORDER BY
  i.item_id;

-- 更新処理 (様々な別解が考えられます)
UPDATE items AS i
SET
  price = i.price + (
    SELECT
      CASE
        WHEN COUNT(*) > 0 THEN COUNT(*) * 50
        ELSE -100
      END
    FROM
      character_items AS ci
      JOIN characters AS c ON c.character_id = ci.character_id
    WHERE
      ci.item_id = i.item_id AND
      ci.qty > 0 AND
      c.deleted_at IS NULL
  )
RETURNING
  i.item_id,
  i.name,
  i.price AS "updated_price";

ROLLBACK;
