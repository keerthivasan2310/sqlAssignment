create database ecommerce;
use ecommerce;
CREATE TABLE gold_member_users
(
 userid VARCHAR(20),
 signup_date DATE
);
CREATE TABLE users
(
 userid VARCHAR(20),
 signup_date DATE
);

CREATE TABLE sales
(
 userid VARCHAR(20),
 created_date DATE,
 product_id INT
);
CREATE TABLE product
(
 product_id INT,
 product_name VARCHAR(50),
 price INT
);
