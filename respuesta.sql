SELECT p.productname
FROM products p
JOIN orderdetails od ON od.productid = p.productid
JOIN orders o ON o.orderid = od.orderid
GROUP BY p.productid, p.productname
HAVING COUNT(DISTINCT o.employeeid) = (SELECT COUNT(*) FROM employees);

SELECT c.companyname
FROM customers c
JOIN orders o ON o.customerid = c.customerid
JOIN orderdetails od ON od.orderid = o.orderid
JOIN products p ON p.productid = od.productid
GROUP BY c.customerid, c.companyname
HAVING MAX(p.unitprice) < 50;

SELECT DISTINCT e.title, e.firstname, e.lastname
FROM employees e
JOIN orders o ON o.employeeid = e.employeeid
JOIN orderdetails od ON od.orderid = o.orderid
JOIN products p ON p.productid = od.productid
WHERE p.productname IN ('Gravad Lax', 'Mishi Kobe Niku');

SELECT DISTINCT
    CONCAT(e.firstname, ' ', e.lastname) AS nombre_empleado,
    c.companyname AS nombre_cliente
FROM orders o
JOIN employees e ON e.employeeid = o.employeeid
JOIN customers c ON c.customerid = o.customerid
JOIN shippers s ON s.shipperid = o.shipvia
WHERE s.companyname = 'Speedy Express'
  AND c.city = 'Bruxelles';

SELECT DISTINCT
    CONCAT(e.firstname, ' ', e.lastname) AS nombre,
    e.address AS direccion,
    e.city AS ciudad,
    e.region AS region
FROM employees e
JOIN orders o ON o.employeeid = e.employeeid
WHERE o.shipcountry = 'Belgium';