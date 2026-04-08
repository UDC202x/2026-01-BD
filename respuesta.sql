
SELECT p.productname
FROM products p
WHERE NOT EXISTS (
    SELECT e.employeeid
    FROM employees e
    WHERE NOT EXISTS (
        SELECT 1
        FROM orders o
        JOIN orderdetails od ON o.orderid = od.orderid
        WHERE o.employeeid = e.employeeid
          AND od.productid = p.productid
    )
);


SELECT DISTINCT c.companyname
FROM customers c
WHERE c.customerid NOT IN (
    SELECT o.customerid
    FROM orders o
    JOIN orderdetails od ON o.orderid = od.orderid
    JOIN products p ON od.productid = p.productid
    WHERE p.unitprice >= 50
);


SELECT DISTINCT e.title, e.firstname || ' ' || e.lastname AS nombre
FROM employees e
JOIN orders o ON e.employeeid = o.employeeid
JOIN orderdetails od ON o.orderid = od.orderid
JOIN products p ON od.productid = p.productid
WHERE p.productname IN ('Gravad lax', 'Mishi Kobe Niku');


SELECT DISTINCT 
    e.firstname || ' ' || e.lastname AS nombre_empleado,
    c.companyname AS nombre_cliente
FROM orders o
JOIN employees e ON o.employeeid = e.employeeid
JOIN customers c ON o.customerid = c.customerid
JOIN shippers s ON o.shipvia = s.shipperid
WHERE s.companyname = 'Speedy Express'
  AND c.city = 'Bruxelles';


SELECT DISTINCT 
    e.firstname || ' ' || e.lastname AS nombre,
    e.address,
    e.city,
    e.region
FROM employees e
JOIN orders o ON e.employeeid = o.employeeid
WHERE o.shipcountry = 'Belgium';
