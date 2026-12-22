SET
  search_path TO w12;

-- アイテムを基準に総流通量を集計（論理削除キャラの所持数を含まない）
SELECT
  i.item_id,
  i.name AS "item",
  COALESCE(SUM(ci.qty), 0) AS "total_qty",
  COUNT(c.character_id) AS "holder_cnt"
FROM
  items AS i
  LEFT JOIN (
    character_items AS ci
    JOIN characters AS c ON (
      c.character_id = ci.character_id AND
      c.deleted_at IS NULL
    )
  ) ON (
    i.item_id = ci.item_id AND
    ci.qty > 0
  )
GROUP BY
  i.item_id
ORDER BY
  i.item_id;
