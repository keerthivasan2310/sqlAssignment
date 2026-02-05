select s.userid,sum(p.price) as totalAmount
from sales s
join product p
on s.product_id = p.product_id
group by s.userid;


SELECT * FROM gold_member_users;
SELECT * FROM users;
SELECT * FROM sales;
SELECT * FROM product;
