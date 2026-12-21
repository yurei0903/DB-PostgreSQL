SET
  search_path TO w10;

START TRANSACTION;

-- 確認: 流通数が6個以上のアイテムの現在価格
SELECT
  i.item_id,
  MAX(i.name) AS "item",
  MAX(i.price) AS "price",
  SUM(ci.qty) AS "total"
FROM
  items AS i
  JOIN character_items AS ci ON i.item_id = ci.item_id
  JOIN characters AS c ON ci.character_id = c.character_id
WHERE
  c.deleted_at IS NULL
GROUP BY
  i.item_id
HAVING
  SUM(ci.qty) >= 6
ORDER BY
  i.item_id;

-- 更新処理 (様々な別解が考えられます)
UPDATE items
SET
  price = CEILING(price * 1.2 / 10) * 10
WHERE
  item_id IN (
    SELECT
      i.item_id
    FROM
      items AS i
      JOIN character_items AS ci ON i.item_id = ci.item_id
      JOIN characters AS c ON ci.character_id = c.character_id
    WHERE
      c.deleted_at IS NULL
    GROUP BY
      i.item_id
    HAVING
      SUM(ci.qty) >= 6
  )
RETURNING
  item_id,
  name,
  price AS "updated_price";

ROLLBACK;
