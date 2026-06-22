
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

-- Exercise-2
# 1.
SELECT 
    country, COUNT(*) AS 'No. of customers'
FROM
    customers
GROUP BY country;

# 2.
SELECT 
    city, COUNT(*) AS 'No. of customers'
FROM
    customers
GROUP BY city;

# 3.
SELECT    
    jobTitle, COUNT(*) AS noOfEmployees
FROM
    employees
GROUP BY jobTitle;

# 4.
SELECT 
    officeCode, 
    COUNT(*) AS total_Employees
FROM
    employees
GROUP BY officeCode;

# 5. 
SELECT 
    productLine, 
    COUNT(*) AS products_Count
FROM
    products
GROUP BY productLine;

# 6.
SELECT 
    customerNumber, 
    SUM(amount) AS total_payments
FROM
    payments
GROUP BY customerNumber;

# 7. 
SELECT
    productCode,
    SUM(quantityOrdered) AS total_quantity_ordered
FROM orderdetails
GROUP BY productCode;

# 8.
SELECT
    productCode,
    SUM(quantityOrdered * priceEach) AS total_sales
FROM orderdetails
GROUP BY productCode;

# 9. 
SELECT
    productLine,
    SUM(MSRP) AS total_msrp
FROM products
GROUP BY productLine;

# 10. 
SELECT
    productLine,
    SUM(quantityInStock) AS total_inventory
FROM products
GROUP BY productLine;

# 11.
SELECT
    country,
    AVG(creditLimit) AS avg_credit_limit
FROM customers
GROUP BY country;

# 12. 
SELECT
    customerNumber,
    AVG(amount) AS average_payment
FROM payments
GROUP BY customerNumber;

# 13.
SELECT
    productLine,
    AVG(MSRP) AS avg_msrp
FROM products
GROUP BY productLine;

# 14.
SELECT
    productLine,
    AVG(buyPrice) AS avg_buy_price
FROM products
GROUP BY productLine;

# 15. 
SELECT
    country,
    MIN(creditLimit) AS lowest_credit_limit
FROM customers
GROUP BY country;

# 16.
SELECT
    productLine,
    MIN(buyPrice) AS cheapest_product
FROM products
GROUP BY productLine;

# 17. 
SELECT
    country,
    MAX(creditLimit) AS highest_credit_limit
FROM customers
GROUP BY country;

# 18. 
SELECT
    productLine,
    MAX(MSRP) AS highest_msrp
FROM products
GROUP BY productLine;

# 19.
SELECT
    country,
    COUNT(*) AS total_customers,
    AVG(creditLimit) AS avg_credit_limit,
    MAX(creditLimit) AS max_credit_limit,
    MIN(creditLimit) AS min_credit_limit
FROM customers
GROUP BY country;

# 20. 
SELECT
    productLine,
    COUNT(*) AS total_products,
    AVG(MSRP) AS avg_msrp,
    MAX(MSRP) AS max_msrp,
    MIN(MSRP) AS min_msrp
FROM products
GROUP BY productLine;

# 21. 
SELECT
    status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY status;

# 22.
SELECT
    country,
    COUNT(*) AS total_offices
FROM offices
GROUP BY country;

# 23.
SELECT
    salesRepEmployeeNumber,
    COUNT(*) AS total_customers
FROM customers
GROUP BY salesRepEmployeeNumber;

# 24.
SELECT
    paymentDate,
    SUM(amount) AS total_payments
FROM payments
GROUP BY paymentDate;

# 25.
SELECT
    productCode,
    AVG(quantityOrdered) AS avg_quantity
FROM orderdetails
GROUP BY productCode;

# 26.
SELECT
    customerNumber,
    MAX(amount) AS highest_payment
FROM payments
GROUP BY customerNumber;

# 27. 
SELECT
    customerNumber,
    MIN(amount) AS lowest_payment
FROM payments
GROUP BY customerNumber;

# 28.
SELECT
    orderDate,
    COUNT(*) AS total_orders
FROM orders
GROUP BY orderDate;

# 29. 
SELECT
    productScale,
    AVG(MSRP) AS avg_msrp
FROM products
GROUP BY productScale;

# 30.
SELECT
    productVendor,
    COUNT(*) AS total_products,
    AVG(MSRP) AS avg_msrp,
    MAX(MSRP) AS max_msrp,
    MIN(MSRP) AS min_msrp
FROM products
GROUP BY productVendor;

# 31. 
SELECT
    productVendor,
    COUNT(*) AS total_products
FROM products
GROUP BY productVendor;

# 32. 
SELECT
    productScale,
    COUNT(*) AS total_products
FROM products
GROUP BY productScale;

# 33. 
SELECT
    productVendor,
    SUM(quantityInStock) AS total_stock
FROM products
GROUP BY productVendor;

# 34.
SELECT
    salesRepEmployeeNumber,
    AVG(creditLimit) AS avg_credit_limit
FROM customers
GROUP BY salesRepEmployeeNumber;

# 35. 
SELECT
    customerNumber,
    COUNT(*) AS total_payments,
    SUM(amount) AS total_amount,
    AVG(amount) AS avg_amount,
    MAX(amount) AS max_amount,
    MIN(amount) AS min_amount
FROM payments
GROUP BY customerNumber;
