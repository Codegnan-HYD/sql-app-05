USE practice_db_1;

/*----------------------------------------------EXCERCISES-PART 1---------------------------------------------------*/

# 1. Display all customers sorted by customer name.
SELECT 
    *
FROM
    customers
ORDER BY customerName;

# 2. Display customers sorted by credit limit from highest to lowest.
SELECT 
    *
FROM
    customers
ORDER BY creditLimit DESC;

# 3. Display customers sorted by country and customer name.
SELECT 
    *
FROM
    customers
ORDER BY country , customerName;

# 4. Display customers sorted by city in alphabetical order.
SELECT 
    *
FROM
    customers
ORDER BY city ASC;

# 5. Display the top 10 customers with the highest credit limits.
SELECT 
    *
FROM
    customers
ORDER BY creditLimit DESC
LIMIT 10;

# 6. Display all employees sorted by last name.
SELECT 
    *
FROM
    customers
ORDER BY contactLastName;

# 7. Display employees sorted by job title and last name.
SELECT 
    *
FROM
    employees
ORDER BY jobTitle , lastName;

# 8. Display employees sorted by office code and first name.
SELECT 
    *
FROM
    employees
ORDER BY officeCode , firstName;

# 9. Display products sorted by product name.
SELECT 
    *
FROM
    products
ORDER BY productName;

# 10. Display products sorted by MSRP from highest to lowest
SELECT 
    *
FROM
    products
ORDER BY MSRP DESC;

# 11. Display products sorted by quantity in stock.
SELECT 
    *
FROM
    products
ORDER BY quantityInStock; 

# 12. Display products sorted by product line and then by MSRP.
SELECT 
    *
FROM
    products
ORDER BY productLine , MSRP;

# 13. Display orders sorted by order date (latest first).
SELECT 
    *
FROM
    orders
ORDER BY orderDate DESC;

# 14. Display orders sorted by status and order date.
SELECT 
    *
FROM
    orders
ORDER BY status ASC , orderDate ASC;

# 15. Display orders sorted by shipped date.
SELECT 
    *
FROM
    orders
ORDER BY shippedDate;

# 16. Display payments sorted by payment amount from highest to lowest.
SELECT 
    *
FROM
    payments
ORDER BY amount DESC;

# 17. Display payments sorted by payment date (most recent first).
SELECT 
    *
FROM
    payments
ORDER BY paymentDate DESC;

# 18. Display payments sorted by customer number and payment amount.
SELECT 
    *
FROM
    payments
ORDER BY customerNumber , amount;

# 19. Display offices sorted by country and city.
SELECT 
    *
FROM
    offices
ORDER BY country , city;

# 20. Display order details sorted by quantity ordered and price.
SELECT 
    *
FROM
    orderdetails
ORDER BY quantityOrdered , priceEach;

# 21. Display the 5 cheapest products. 
SELECT 
    *
FROM
    products
ORDER BY MSRP ASC
LIMIT 5;

# 22. Display the 10 most recently shipped orders. 
SELECT 
    *
FROM
    orders
ORDER BY shippedDate DESC
LIMIT 10;

# 23. Display customers from the USA ordered by credit limit. 
SELECT 
    *
FROM
    customers
WHERE
    country = 'USA'
ORDER BY creditLimit;

# 24. Display products in the "Classic Cars" product line ordered by MSRP.
SELECT 
    *
FROM
    products
WHERE
    productLine = 'Classic Cars'
ORDER BY MSRP;

# 25. Display employees ordered by office code descending and last name ascending. 
SELECT 
    *
FROM
    employees
ORDER BY officeCode DESC , lastName ASC;

# 26. Display payments greater than 50,000 ordered by amount descending. 
SELECT 
    *
FROM
    payments
WHERE
    amount > 50000
ORDER BY amount DESC;

# 27. Display orders with status 'Shipped' ordered by shipped date. 
SELECT 
    *
FROM
    orders
WHERE
    status = 'Shipped'
ORDER BY shippedDate;

# 28. Display offices ordered by territory and country. 
SELECT 
    *
FROM
    offices
ORDER BY territory , country;

# 29. Display products ordered by buy price descending. 
SELECT 
    *
FROM
    products
ORDER BY buyPrice DESC;

# 30. Display customers ordered by country, state, and city.
SELECT 
    *
FROM
    customers
ORDER BY country , state , city;

# 31. Top 10 Most Expensive Products
SELECT 
    *
FROM
    products
ORDER BY MSRP DESC
LIMIT 10;

# 32. Top 10 Customers by Credit Limit
SELECT 
    *
FROM
    customers
ORDER BY creditLimit DESC
LIMIT 10;

# 33. Latest 20 Payments
SELECT 
    *
FROM
    payments
ORDER BY paymentDate DESC
LIMIT 20;

# 34. Employees Sorted by Job Title and Last Name
SELECT 
    *
FROM
    employees
ORDER BY jobTitle , lastName;

# 35. Products Sorted by Product Line and Buy Price
SELECT 
    *
FROM
    products
ORDER BY productLine , buyPrice;


/*----------------------------------------------EXCERCISES-PART 2---------------------------------------------------*/

# 1. Count customers in each country
SELECT * FROM customers;
SELECT 
    country, 
    COUNT(*) AS customersCount
FROM
    customers
GROUP BY country;

# 2. Count customers in each city
SELECT 
    city, 
    COUNT(*) AS customersCount
FROM
    customers
GROUP BY city;

# 3. Count employees by job title
SELECT 
    jobTitle, 
    COUNT(*) AS noOfEmployees
FROM
    employees
GROUP BY jobTitle;

# 4. Count employees in each office
SELECT 
    officeCode, 
    COUNT(*) AS total_Employees
FROM
    employees
GROUP BY officeCode;

# 5. Count products in each product line
SELECT 
    productLine, 
    COUNT(*) AS products_Count
FROM
    products
GROUP BY productLine;

# 6. Total payments received from each customer
SELECT 
    customerNumber, 
    SUM(amount) AS total_payments
FROM
    payments
GROUP BY customerNumber;

# 7. Total quantity ordered for each product
SELECT
    productCode,
    SUM(quantityOrdered) AS total_quantity_ordered
FROM orderdetails
GROUP BY productCode;

# 8. Total sales amount per product
SELECT
    productCode,
    SUM(quantityOrdered * priceEach) AS total_sales
FROM orderdetails
GROUP BY productCode;

# 9. Total MSRP value of products in each product line
SELECT
    productLine,
    SUM(MSRP) AS total_msrp
FROM products
GROUP BY productLine;

# 10. Total inventory quantity in each product line
SELECT
    productLine,
    SUM(quantityInStock) AS total_inventory
FROM products
GROUP BY productLine;

# 11. Average credit limit by country
SELECT
    country,
    AVG(creditLimit) AS avg_credit_limit
FROM customers
GROUP BY country;

# 12. Average payment amount by customer
SELECT
    customerNumber,
    AVG(amount) AS average_payment
FROM payments
GROUP BY customerNumber;

# 13. Average MSRP by product line
SELECT
    productLine,
    AVG(MSRP) AS avg_msrp
FROM products
GROUP BY productLine;

# 14. Average buy price by product line
SELECT
    productLine,
    AVG(buyPrice) AS avg_buy_price
FROM products
GROUP BY productLine;

# 15. Lowest credit limit in each country
SELECT
    country,
    MIN(creditLimit) AS lowest_credit_limit
FROM customers
GROUP BY country;

# 16. Cheapest product in each product line
SELECT
    productLine,
    MIN(buyPrice) AS cheapest_product
FROM products
GROUP BY productLine;

# 17. Highest credit limit in each country
SELECT
    country,
    MAX(creditLimit) AS highest_credit_limit
FROM customers
GROUP BY country;

# 18. Most expensive product in each product line
SELECT
    productLine,
    MAX(MSRP) AS highest_msrp
FROM products
GROUP BY productLine;

# 19. Customer statistics by country
SELECT
    country,
    COUNT(*) AS total_customers,
    AVG(creditLimit) AS avg_credit_limit,
    MAX(creditLimit) AS max_credit_limit,
    MIN(creditLimit) AS min_credit_limit
FROM customers
GROUP BY country;

# 20. Product statistics by product line
SELECT
    productLine,
    COUNT(*) AS total_products,
    AVG(MSRP) AS avg_msrp,
    MAX(MSRP) AS max_msrp,
    MIN(MSRP) AS min_msrp
FROM products
GROUP BY productLine;

# 21. Count orders by status
SELECT
    status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY status;

# 22. Count offices by country
SELECT
    country,
    COUNT(*) AS total_offices
FROM offices
GROUP BY country;

# 23. Count customers by salesRepEmployeeNumber
SELECT
    salesRepEmployeeNumber,
    COUNT(*) AS total_customers
FROM customers
GROUP BY salesRepEmployeeNumber;

# 24. Find total payments received on each payment date
SELECT
    paymentDate,
    SUM(amount) AS total_payments
FROM payments
GROUP BY paymentDate;

# 25. Find average quantity ordered for each product
SELECT
    productCode,
    AVG(quantityOrdered) AS avg_quantity
FROM orderdetails
GROUP BY productCode;

# 26. Find highest payment made by each customer
SELECT
    customerNumber,
    MAX(amount) AS highest_payment
FROM payments
GROUP BY customerNumber;

# 27. Find lowest payment made by each customer
SELECT
    customerNumber,
    MIN(amount) AS lowest_payment
FROM payments
GROUP BY customerNumber;

# 28. Find total number of orders for each order date
SELECT
    orderDate,
    COUNT(*) AS total_orders
FROM orders
GROUP BY orderDate;

# 29. Find average MSRP for products grouped by scale
SELECT
    productScale,
    AVG(MSRP) AS avg_msrp
FROM products
GROUP BY productScale;

# 30. Find product statistics grouped by vendor
SELECT
    productVendor,
    COUNT(*) AS total_products,
    AVG(MSRP) AS avg_msrp,
    MAX(MSRP) AS max_msrp,
    MIN(MSRP) AS min_msrp
FROM products
GROUP BY productVendor;

# 31. Count products by product vendor
SELECT
    productVendor,
    COUNT(*) AS total_products
FROM products
GROUP BY productVendor;

# 32. Count products by product scale
SELECT
    productScale,
    COUNT(*) AS total_products
FROM products
GROUP BY productScale;

# 33. Total stock available by product vendor
SELECT
    productVendor,
    SUM(quantityInStock) AS total_stock
FROM products
GROUP BY productVendor;

# 34. Average credit limit by sales representative
SELECT
    salesRepEmployeeNumber,
    AVG(creditLimit) AS avg_credit_limit
FROM customers
GROUP BY salesRepEmployeeNumber;

# 35. Payment statistics by customer
SELECT
    customerNumber,
    COUNT(*) AS total_payments,
    SUM(amount) AS total_amount,
    AVG(amount) AS avg_amount,
    MAX(amount) AS max_amount,
    MIN(amount) AS min_amount
FROM payments
GROUP BY customerNumber;



 


