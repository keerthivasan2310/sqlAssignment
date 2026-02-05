exec sp_rename 'product.pice','price_value','column'
select * from product;


update product set product_name= 'Iphone'
where product_name = 'Ipad'

exec sp_rename 'gold_member_users','gold_membership_users'

select * from gold_membership_users;

