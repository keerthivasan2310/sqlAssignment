CREATE TABLE sales_data
(
    productid INT,
    sale_date DATE,
    quantity_sold INT
);

INSERT INTO sales_data VALUES
(1, '2022-01-01', 20),
(2, '2022-01-01', 15),
(1, '2022-01-02', 10),
(2, '2022-01-02', 25),
(1, '2022-01-03', 30),
(2, '2022-01-03', 18),
(1, '2022-01-04', 12),
(2, '2022-01-04', 22);

select * from
(select rank() over(partition by productid order by sale_date desc) as rnk ,productid,sale_date
from sales_data)
t
where rnk =1;



SELECT *,
       LAG(quantity_sold) OVER(PARTITION BY productid ORDER BY sale_date) AS prev_qty,
       quantity_sold - LAG(quantity_sold) OVER(PARTITION BY productid ORDER BY sale_date) AS diff_qty
FROM sales_data;


SELECT *,
       FIRST_VALUE(quantity_sold) OVER(PARTITION BY productid ORDER BY sale_date) AS first_qty,
       LAST_VALUE(quantity_sold) OVER(
           PARTITION BY productid
           ORDER BY sale_date
           ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
       ) AS last_qty
FROM sales_data;
