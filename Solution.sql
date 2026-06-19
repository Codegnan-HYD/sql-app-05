USE practice_db_1;


#Display all customers sorted by customer name

SELECT * FROM customers
ORDER BY customerName;


#Display customers sorted by credit limit from highest to lowest

SELECT * FROM customers
ORDER BY creditLimit DESC;

#Display customers sorted by country and customer name.

SELECT * FROM customers
ORDER BY country, customerName;

#Display customers sorted by city in alphabetical order.

SELECT * FROM customers
ORDER BY country, customerName;

#Display the top 10 customers with the highest credit limits.

SELECT * FROM customers
ORDER BY creditLimit DESC
LIMIT 10;

#Display all employees sorted by last name.

SELECT * FROM employees
ORDER BY lastName;

#Display employees sorted by job title and last name.

SELECT * FROM employees
ORDER BY jobTitle, lastName;

#Display employees sorted by office code and first name.

SELECT * FROM employees
ORDER BY officeCode, firstName;

#Display products sorted by product name.

SELECT * FROM products
ORDER BY productName;

#. Display products sorted by MSRP from highest to lowest.

SELECT * FROM products
ORDER BY MSRP DESC;

#. Display products sorted by quantity in stock.

SELECT * FROM products
ORDER BY quantityInStock;

#Display products sorted by product line and then by MSRP.

SELECT * FROM products
ORDER BY productLine, MSRP;

SELECT * FROM orders
ORDER BY orderDate DESC;

SELECT * FROM orders
ORDER BY status, orderDate;


SELECT * FROM orders
ORDER BY shippedDate;

SELECT * FROM payments
ORDER BY amount DESC;

SELECT * FROM payments
ORDER BY paymentDate DESC;

SELECT * FROM payments
ORDER BY customerNumber, amount;

SELECT * FROM offices
ORDER BY country, city;

SELECT * FROM orderdetails
ORDER BY quantityOrdered, priceEach;

SELECT * FROM products
ORDER BY MSRP
LIMIT 5;

SELECT * FROM orders
WHERE shippedDate IS NOT NULL
ORDER BY shippedDate DESC
LIMIT 10;

SELECT * FROM customers
WHERE country='USA'
ORDER BY creditLimit;

SELECT * FROM products
WHERE productLine='Classic Cars'
ORDER BY MSRP;

SELECT * FROM employees
ORDER BY officeCode DESC, lastName ASC;

SELECT * FROM payments
WHERE amount > 50000
ORDER BY amount DESC;

SELECT * FROM orders
WHERE status='Shipped'
ORDER BY shippedDate;

SELECT * FROM offices
ORDER BY territory, country;

SELECT * FROM products
ORDER BY buyPrice DESC;

SELECT * FROM customers
ORDER BY country, state, city;

SELECT * FROM products
ORDER BY MSRP DESC
LIMIT 10;

SELECT * FROM customers
ORDER BY creditLimit DESC
LIMIT 10;

SELECT * FROM payments
ORDER BY paymentDate DESC
LIMIT 20;

SELECT * FROM employees
ORDER BY jobTitle, lastName;

SELECT * FROM products
ORDER BY productLine, buyPrice;