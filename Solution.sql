USE practice_db_1;

                              -- Exercises – Part 1
-- 1
SELECT * FROM customers ORDER BY customerName;
-- 2
SELECT * FROM customers ORDER BY creditLimit DESC;
-- 3
SELECT * FROM customers ORDER BY country,customerName;
-- 4
SELECT * FROM customers ORDER BY city;
-- 5
SELECT * FROM customers ORDER BY creditLimit DESC LIMIT 10;
-- 6
SELECT * FROM employees ORDER BY lastname;
-- 7
SELECT * FROM employees ORDER BY jobTitle,lastName ;
-- 8
SELECT * FROM employees ORDER BY officeCode,firstName;
-- 9
SELECT * FROM products ORDER BY productName;
-- 10
SELECT * FROM products ORDER BY MSRP DESC;
-- 11
SELECT * FROM products ORDER BY quantityInStock;
-- 12
SELECT * FROM products ORDER BY productLine,MSRP;
-- 13
SELECT * FROM orders ORDER BY orderdate DESC;
-- 14
SELECT * FROM orders ORDER BY status,orderDate;
-- 15
SELECT * FROM orders ORDER BY shippedDate;
-- 16
SELECT * FROM payments ORDER BY amount DESC;
-- 17
SELECT * FROM payments ORDER BY paymentDate DESC;
-- 18
SELECT * FROM payments ORDER BY customerNumber,amount;
-- 19
SELECT * FROM offices ORDER BY country,city;
-- 20
SELECT * FROM orderDetails ORDER BY quantityOrdered,priceEach;
-- 21
SELECT * FROM products ORDER BY buyPrice ASC LIMIT 5;
-- 22
SELECT * FROM orders ORDER BY shippedDate DESC LIMIT 10;
-- 23
SELECT * FROM customers ORDER BY creditLimit;
-- 24
SELECT * FROM products WHERE productLine = 'Classic Cars' ORDER BY MSRP;
-- 25
SELECT * FROM employees ORDER BY officeCode DESC, lastName ASC;
-- 26
SELECT * FROM payments WHERE amount > 50000 ORDER BY amount DESC;
-- 27
SELECT * FROM orders WHERE status='Shipped' ORDER BY shippedDate;
-- 28
SELECT * FROM offices ORDER BY territory,country;
-- 29
SELECT * FROM products ORDER BY buyPrice DESC;
-- 30
SELECT * FROM customers ORDER BY country,state,city;
-- 31
SELECT * FROM products ORDER BY buyPrice DESC LIMIT 10;
-- 32
SELECT * FROM customers ORDER BY creditLimit LIMIT 10;
-- 33
SELECT * FROM payments ORDER BY paymentDate DESC LIMIT 20;
-- 34
SELECT * FROM employees ORDER BY jobTitle,LastName;
-- 35
SELECT * FROM products ORDER BY productLine,buyPrice;


-- -------------------------------Exercise-part 2------------------------
 -- 1
SELECT 
    country, COUNT(*) AS NO_OF_CUSTOMERS
FROM
    customers
GROUP BY country;
 -- 2
SELECT 
    city, COUNT(*) AS NO_OF_CUSTOMERS
FROM
    customers
GROUP BY city;
 -- 3
SELECT 
    jobTitle, COUNT(*) AS NO_OF_employees
FROM
    employees
GROUP BY jobTitle;
 -- 4
SELECT 
    officeCode, COUNT(*) AS NO_OF_employees
FROM
    employees
GROUP BY officeCode;
 -- 5
SELECT 
    productLine, COUNT(*) AS NO_OF_products
FROM
    products
GROUP BY productLine;
 -- 6
SELECT 
    customerNumber, SUM(amount) AS total_payments_recieved
FROM
    payments
GROUP BY customerNumber;
 -- 7
SELECT 
    productCode, SUM(quantityOrdered) AS quantity_orderd
FROM
    orderdetails
GROUP BY productCode;
 -- 8
SELECT 
    productCode,
    SUM(quantityOrdered * priceEach) AS Total_sales_amount
FROM
    orderdetails
GROUP BY productCode;
 -- 9
SELECT 
    productLine, SUM(MSRP) AS TOTAL_MSRP_VALUE
FROM
    products
GROUP BY productLine;
 -- 10
SELECT 
    productLine,
    SUM(quantityInStock) AS total_inventory_quantity
FROM
    products
GROUP BY productLine;
 -- 11
SELECT 
    country, AVG(creditLimit) AS average_creditlimit
FROM
    customers
GROUP BY country;
 -- 12
SELECT 
    customerNumber, AVG(amount) AS average_payment_amount
FROM
    payments
GROUP BY customerNumber;
 -- 13
SELECT 
    productLine, AVG(MSRP) AS AVERAGE_MSRP
FROM
    products
GROUP BY productLine;
 -- 14
SELECT 
    productLine, AVG(buyPrice) AS avg_buyPrice
FROM
    products
GROUP BY productLine;
 -- 15
SELECT 
    country, MIN(creditLimit) AS minimum_credit_limit
FROM
    customers
GROUP BY country;
 -- 16
SELECT 
    productLine, MIN(buyPrice) AS cheapest_poduct
FROM
    products
GROUP BY productLine;
-- 17
SELECT
    country,
    MAX(creditLimit) AS highest_credit_limit
FROM customers
GROUP BY country;
-- 18
SELECT productLine, MAX(MSRP) AS most_expensive_product
FROM products
GROUP BY productLine;
-- 19
SELECT country,
       COUNT(*) AS total_customers,
       AVG(creditLimit) AS avg_credit_limit,
       MIN(creditLimit) AS min_credit_limit,
       MAX(creditLimit) AS max_credit_limit
FROM customers
GROUP BY country;
-- 20
SELECT productLine,
       COUNT(*) AS total_products,
       AVG(MSRP) AS avg_MSRP,
       MIN(MSRP) AS min_MSRP,
       MAX(MSRP) AS max_MSRP
FROM products
GROUP BY productLine;
-- 21
SELECT status, COUNT(*) AS total_orders
FROM orders
GROUP BY status;

-- 22
SELECT
    country,
    COUNT(*) AS total_offices
FROM offices
GROUP BY country;

-- 23
SELECT
    salesRepEmployeeNumber,
    COUNT(*) AS total_customers
FROM customers
GROUP BY salesRepEmployeeNumber;

-- 24
SELECT
    paymentDate,
    SUM(amount) AS total_payments
FROM payments
GROUP BY paymentDate;

-- 25
SELECT
    productCode,
    AVG(quantityOrdered) AS avg_quantity
FROM orderdetails
GROUP BY productCode;

-- 26
SELECT
    customerNumber,
    MAX(amount) AS highest_payment
FROM payments
GROUP BY customerNumber;

-- 27
SELECT
    customerNumber,
    MIN(amount) AS lowest_payment
FROM payments
GROUP BY customerNumber;

-- 28
SELECT
    orderDate,
    COUNT(*) AS total_orders
FROM orders
GROUP BY orderDate;

-- 29
SELECT
    productScale,
    AVG(MSRP) AS avg_msrp
FROM products
GROUP BY productScale;

-- 30
SELECT
    productVendor,
    COUNT(*) AS total_products,
    AVG(MSRP) AS avg_msrp,
    MAX(MSRP) AS max_msrp,
    MIN(MSRP) AS min_msrp
FROM products
GROUP BY productVendor;

-- 31
SELECT
    productVendor,
    COUNT(*) AS total_products
FROM products
GROUP BY productVendor;

-- 32
SELECT
    productScale,
    COUNT(*) AS total_products
FROM products
GROUP BY productScale;

-- 33
SELECT
    productVendor,
    SUM(quantityInStock) AS total_stock
FROM products
GROUP BY productVendor;

-- 34
SELECT
    salesRepEmployeeNumber,
    AVG(creditLimit) AS avg_credit_limit
FROM customers
GROUP BY salesRepEmployeeNumber;

-- 35
SELECT
    customerNumber,
    COUNT(*) AS total_payments,
    SUM(amount) AS total_amount,
    AVG(amount) AS avg_amount,
    MAX(amount) AS max_amount,
    MIN(amount) AS min_amount
FROM payments
GROUP BY customerNumber;






                            


