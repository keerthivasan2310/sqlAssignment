
SELECT
(SELECT COUNT(*) FROM gold_member_users) gold_count,
(SELECT COUNT(*) FROM users) user_count,
(SELECT COUNT(*) FROM sales) sales_count,
(SELECT COUNT(*) FROM product) product_count;
