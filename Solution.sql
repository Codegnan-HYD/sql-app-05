USE practice_db_1;

# 1. Display all customers sorted by customer name.
SELECT * FROM customers ORDER BY customerName;

# 2. Display customers sorted by credit limit from highest to lowest.
SELECT * FROM customers ORDER BY creditLimit DESC;

# 3. Display customers sorted by country and customer name.
SELECT * FROM customers ORDER BY country,customerName;

# 4. Display customers sorted by city in alphabetical order.
SELECT * FROM customers ORDER BY city ASC;

# 5. Display the top 10 customers with the highest credit limits.
SELECT * FROM customers ORDER BY creditLimit DESC LIMIT 10;

# 6. Display all employees sorted by last name.
SELECT * FROM customers ORDER BY contactLastName;

# 7. Display employees sorted by job title and last name.
SELECT * FROM employees ORDER BY jobTitle,lastName;

# 8. Display employees sorted by office code and first name.
SELECT * FROM employees ORDER BY officeCode,firstName;

# 9. Display products sorted by product name.
SELECT * FROM products ORDER BY productName;

# 10. Display products sorted by MSRP from highest to lowest
SELECT * FROM products ORDER BY MSRP DESC;

# 11. Display products sorted by quantity in stock.
SELECT * FROM products ORDER BY quantityInStock; 

# 12. Display products sorted by product line and then by MSRP.
SELECT * FROM products ORDER BY productLine,MSRP;

# 13. Display orders sorted by order date (latest first).
SELECT * FROM orders ORDER BY orderDate DESC;

# 14. Display orders sorted by status and order date.
SELECT * FROM orders ORDER BY status ASC,orderDate ASC;

# 15. Display orders sorted by shipped date.
SELECT * FROM orders ORDER BY shippedDate;

# 16. Display payments sorted by payment amount from highest to lowest.
SELECT * FROM payments ORDER BY amount DESC;

# 17. Display payments sorted by payment date (most recent first).
SELECT * FROM payments ORDER BY paymentDate DESC;

# 18. Display payments sorted by customer number and payment amount.
SELECT * FROM payments ORDER BY customerNumber,amount;

# 19. Display offices sorted by country and city.
SELECT * FROM offices ORDER BY country,city;

# 20. Display order details sorted by quantity ordered and price.
SELECT * FROM orderdetails ORDER BY quantityOrdered,priceEach;

# 21. Display the 5 cheapest products. 
SELECT * FROM products ORDER BY MSRP ASC LIMIT 5;

# 22. Display the 10 most recently shipped orders. 
SELECT * FROM orders ORDER BY shippedDate DESC LIMIT 10;

# 23. Display customers from the USA ordered by credit limit. 
SELECT * FROM customers WHERE country='USA' ORDER BY creditLimit;

# 24. Display products in the "Classic Cars" product line ordered by MSRP.
SELECT * FROM products WHERE productLine='Classic Cars' ORDER BY MSRP;

# 25. Display employees ordered by office code descending and last name ascending. 
SELECT * FROM employees ORDER BY officeCode DESC,lastName ASC;

# 26. Display payments greater than 50,000 ordered by amount descending. 
SELECT * FROM payments WHERE amount>50000 ORDER BY amount DESC;

# 27. Display orders with status 'Shipped' ordered by shipped date. 
SELECT * FROM orders WHERE status='Shipped' ORDER BY shippedDate;

# 28. Display offices ordered by territory and country. 
SELECT * FROM offices ORDER BY territory,country;

# 29. Display products ordered by buy price descending. 
SELECT * FROM products ORDER BY buyPrice DESC;

# 30. Display customers ordered by country, state, and city.
SELECT * FROM customers ORDER BY county,state,city;

# 31. Top 10 Most Expensive Products
SELECT * FROM products ORDER BY MSRP DESC LIMIT 10;

# 32. Top 10 Customers by Credit Limit
SELECT * FROM customers ORDER BY creditLimit DESC LIMIT 10;

# 33. Latest 20 Payments
SELECT * FROM payments ORDER BY paymentDate DESC LIMIT 20;

# 34. Employees Sorted by Job Title and Last Name
SELECT * FROM employees ORDER BY jobTitle,lastName;

# 35. Products Sorted by Product Line and Buy Price
SELECT * FROM products ORDER BY productLine,buyPrice;
 


