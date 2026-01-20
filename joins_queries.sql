-- INNER JOIN: Customers who placed orders
SELECT 
    c.customerNumber,
    c.customerName,
    o.orderNumber,
    o.orderDate,
    o.status
FROM customers c
INNER JOIN orders o
ON c.customerNumber = o.customerNumber;

-- LEFT JOIN: Customers with no orders
SELECT 
    c.customerNumber,
    c.customerName
FROM customers c
LEFT JOIN orders o
ON c.customerNumber = o.customerNumber
WHERE o.orderNumber IS NULL;

-- Revenue per product
SELECT 
    p.productName,
    SUM(od.quantityOrdered * od.priceEach) AS total_revenue
FROM orderdetails od
INNER JOIN products p
ON od.productCode = p.productCode
GROUP BY p.productName
ORDER BY total_revenue DESC;

-- Category wise revenue
SELECT 
    p.productLine AS category,
    SUM(od.quantityOrdered * od.priceEach) AS revenue
FROM orderdetails od
INNER JOIN products p
ON od.productCode = p.productCode
GROUP BY p.productLine
ORDER BY revenue DESC;

-- Sales by country and date range
SELECT 
    c.country,
    SUM(od.quantityOrdered * od.priceEach) AS sales
FROM customers c
INNER JOIN orders o ON c.customerNumber = o.customerNumber
INNER JOIN orderdetails od ON o.orderNumber = od.orderNumber
WHERE o.orderDate BETWEEN '2004-01-01' AND '2004-12-31'
GROUP BY c.country;
