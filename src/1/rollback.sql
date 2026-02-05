begin transaction

delete from users where userid ='john';
delete from users where userid = 'michel';

select* from users;

rollback;
