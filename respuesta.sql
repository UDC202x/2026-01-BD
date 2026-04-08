--POSTGREESQL
--PARCIAL 1 BIG DATA - MELISSA ANDREA PIZARRO DUARTE

--Pregunta 1
SELECT p.productName
FROM products p
JOIN orderdetails od ON p.productID = od.productID
JOIN orders o ON od.orderID = o.orderID
GROUP BY p.productID, p.productName
HAVING COUNT(DISTINCT o.employeeID) = (SELECT COUNT(*) FROM employees);

--Pregunta 2
SELECT DISTINCT c.contactname
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    JOIN orderdetails od ON o.orderid = od.orderid
    JOIN products p ON od.productid = p.productid
    WHERE o.customerid = c.customerid
      AND p.unitprice >= 50
);

--Pregunta 3
SELECT DISTINCT e.title, e.firstname, e.lastname
FROM employees e
JOIN orders o ON e.employeeid = o.employeeid
JOIN orderdetails od ON o.orderid = od.orderid
JOIN products p ON od.productid = p.productid
WHERE p.productname IN ('Gravad Lax', 'Mishi Kobe Niku');

--Pregunta 4
SELECT DISTINCT e.firstname, e.lastname, c.contactname
FROM employees e
JOIN orders o ON e.employeeid = o.employeeid
JOIN customers c ON o.customerid = c.customerid
JOIN shippers s ON o.shipvia = s.shipperid
WHERE s.companyname = 'Speedy Express'
  AND c.city = 'Bruxelles';

--Pregunta 5
SELECT DISTINCT e.firstname, e.lastname, e.address, e.city, e.region
FROM employees e
JOIN orders o ON e.employeeid = o.employeeid
WHERE o.shipcountry = 'Belgium';