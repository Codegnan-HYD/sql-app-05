
-- Exercise-1
USE practice_db_1;

SELECT * FROM customers ORDER BY customerName;

SELECT * FROM customers ORDER BY creditLimit DESC;

SELECT * FROM customers ORDER BY country,customerName;

SELECT * FROM customers ORDER BY city;

SELECT * FROM customers ORDER BY creditLimit DESC LIMIT 10;

SELECT * FROM employees ORDER BY lastName;

SELECT * FROM employees ORDER BY jobTitle,lastName;

SELECT * FROM employees ORDER BY officeCode,firstName;

SELECT * FROM products ORDER BY productName;

SELECT * FROM products ORDER BY MSRP DESC;

SELECT * FROM products ORDER BY quantityInStock;

SELECT * FROM products ORDER BY productLine;

SELECT * FROM products ORDER BY productName,MSRP;

SELECT * FROM orders ORDER BY orderDate DESC;

SELECT * FROM orders ORDER BY status,orderDate;

SELECT * FROM orders ORDER BY shippedDate;

SELECT * FROM payments ORDER BY amount DESC;

SELECT * FROM payments ORDER BY paymentDate DESC;

SELECT * FROM payments ORDER BY customerNumber,amount;

SELECT * FROM offices ORDER BY country,city;

SELECT * FROM orderdetails ORDER BY quantityOrdered,priceEach;

SELECT * FROM orderdetails ORDER BY priceEach LIMIT 5;

SELECT * FROM orders ORDER BY shippedDate DESC LIMIT 10;

SELECT * FROM customers WHERE country='USA' ORDER BY creditLimit;

SELECT * FROM products WHERE productLine="Classic Cars" ORDER BY MSRP;

SELECT * FROM employees ORDER BY officeCode DESC,lastName;

SELECT * FROM payments WHERE amount>50000 ORDER BY amount DESC;

SELECT * FROM orders WHERE status="Shipped" ORDER BY shippedDate;

SELECT * FROM offices ORDER BY territory ,country;

SELECT * FROM products ORDER BY buyPrice DESC;

SELECT * FROM products ORDER BY buyPrice DESC LIMIT 10;

SELECT * FROM customers ORDER BY creditLimit DESC LIMIT 10;

SELECT * FROM payments ORDER BY paymentDate DESC LIMIT 20;

SELECT * FROM employees ORDER BY jobTitle,lastName;

SELECT * FROM products ORDER BY productLine,buyPrice;

-- Exericse-2
SELECT country, COUNT(*) FROM customers GROUP BY country;




