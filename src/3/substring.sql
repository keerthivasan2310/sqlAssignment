CREATE TABLE dept_tbl
(
    id_deptname VARCHAR(30),
    emp_name    VARCHAR(30),
    salary      INT
);

INSERT INTO dept_tbl VALUES
('1111-MATH', 'RAHUL', 10000),
('1111-MATH', 'RAKESH', 20000),
('2222-SCIENCE', 'AKASH', 10000),
('222-SCIENCE', 'ANDREW', 10000),
('22-CHEM', 'ANKIT', 25000),
('3333-CHEM', 'SONIKA', 12000),
('4444-BIO', 'HITESH', 2300),
('44-BIO', 'AKSHAY', 10000);

select substring(id_deptname,charindex('-',id_deptname)+1,len(id_deptname) ) as dept_name,
sum(salary) as t_salary
from dept_tbl
group by substring(id_deptname,charindex('-',id_deptname)+1,len(id_deptname) );
