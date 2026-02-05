select s.userid,sum(p.price) total_amt 
from sales s
join gold_member_users g
on s.userid=g.userid 
join product p
on s.product_id = p.product_id
where s.created_date >= g.signup_date
group by s.userid
order by total_amt;
