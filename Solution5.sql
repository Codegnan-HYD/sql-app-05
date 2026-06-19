USE practice_db_1;
 SELECT * FROM customers;
SELECT * FROM customers ORDER BY customerName DESC;
SELECT * FROM customers ORDER BY country ,customerName;
SELECT * FROM customers ORDER BY city ASC;
SELECT * FROM customers  ORDER BY creditLimit DESC LIMIT 10;
SELECT * FROM customers ORDER BY contactLastName;


SELECT * FROM employees;
SELECT * FROM employees ORDER BY jobTitle,lastName;
SELECT * FROM employees ORDER BY officeCode,FirstName;

SELECT * FROM products ORDER BY productName DESC;
SELECT * FROM products ORDER BY MSRP DESC;
SELECT * FROM products ORDER BY quantityInStock;
SELECT * from products ORDER BY productLine ,MSRP;

SELECT * FROM orders ORDER BY orderDate DESC;
SELECT * FROM orders  ORDER BY status,orderDate;
SELECT * FROM orders ORDER BY shippedDate;
SELECT *  FROM payments ORDER BY amount DESC;
SELECT * FROM payments ORDER BY paymentDate DESC;

SELECT * FROM offices ORDER BY country,city DESC;
SELECT * FROM payments  WHERE amount > 50000 ORDER BY amount DESC;
SELECT * FROM offices ORDER BY territory,country ASC;
SELECT * FROM products ORDER BY  buyPrice DESC;
SELECT *  FROM customers ORDER BY country ,state ,city;
SELECT *  FROM products ORDER BY buyPrice LIMIT 10;
SELECT * FROM customers ORDER BY creditLimit LIMIT 10;
SELECT *  FROM payments ORDER BY paymentDate DESC LIMIT 20;
SELECT * FROM employees ORDER BY jobTitle,lastName;
SELECT *  FROM products ORDER BY productLine,buyPrice;

