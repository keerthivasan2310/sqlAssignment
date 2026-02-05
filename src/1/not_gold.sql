USE ecommerce;

select u.userid from users u
left join gold_member_users g
on u.userid = g.userid
where g.userid is null;


