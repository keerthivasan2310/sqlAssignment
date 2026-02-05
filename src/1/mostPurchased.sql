-- most purchased item of a customer
-- how many times the item purchased by the customer

WITH ItemCount AS
(
    SELECT userid, product_id, COUNT(*) AS item_count
    FROM sales
    GROUP BY userid, product_id
),
MaxItem AS
(
    SELECT userid, MAX(item_count) AS max_count
    FROM ItemCount
    GROUP BY userid
)
SELECT i.userid AS customer_name,
       p.product_name,
       i.item_count
FROM ItemCount i
JOIN MaxItem m
ON i.userid = m.userid
AND i.item_count = m.max_count
JOIN product p
ON i.product_id = p.product_id;
