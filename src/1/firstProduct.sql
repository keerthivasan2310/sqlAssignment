select s.userid,p.product_name
from sales s join product p
on s.product_id = p.product_id
where created_date in 
(select min(created_date) from sales
group by userid);

