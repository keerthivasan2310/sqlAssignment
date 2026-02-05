INSERT INTO product VALUES (3,'Laptop',330);

SELECT product_name, COUNT(*) exist
FROM product
GROUP BY product_name
HAVING COUNT(*)>1;
