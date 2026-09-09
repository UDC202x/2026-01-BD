SELECT p.productname
FROM products p
JOIN orderdetails od ON p.productid = od.productid
JOIN orders o ON od.orderid = o.orderid
WHERE o.employeeid IS NOT NULL
GROUP BY p.productid, p.productname
HAVING COUNT(DISTINCT o.employeeid) = (SELECT COUNT(*) FROM employees); 

SELECT c.contactname
FROM customers c
JOIN orders o ON c.customerid = o.customerid
JOIN orderdetails od ON o.orderid = od.orderid
JOIN products p ON od.productid = p.productid
GROUP BY c.customerid, c.contactname
HAVING MAX(p.unitprice) < 50;

SELECT DISTINCT e.title, e.firstname, e.lastname
FROM employees e
JOIN orders o ON e.employeeid = o.employeeid
JOIN orderdetails od ON o.orderid = od.orderid
JOIN products p ON od.productid = p.productid
WHERE p.productname IN ('Gravad Lax', 'Mishi Kobe Niku');

SELECT e.lastname, e.firstname, c.contactname
FROM orders o
JOIN employees e ON o.employeeid = e.employeeid
JOIN customers c ON o.customerid = c.customerid
JOIN shippers s ON o.shipvia = s.shipperid
WHERE s.companyname = 'Speedy Express'
AND c.city = 'Brussels';

SELECT DISTINCT e.firstname, e.lastname, e.address, e.city, e.region
FROM employees e
JOIN orders o ON e.employeeid = o.employeeid
WHERE o.shipcountry = 'Belgium';