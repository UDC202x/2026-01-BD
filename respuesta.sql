SELECT p.productname
FROM products p
JOIN orderdetails od 
	ON p.productid = od.productid
JOIN orders o 
	ON od.orderid = o.orderid
GROUP BY p.productid, p.productname
HAVING COUNT(DISTINCT o.employeeid) = (
    SELECT COUNT(*) FROM employees
);

SELECT c.contactname
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    JOIN orderdetails od 
		ON o.orderid  = od.orderid
    JOIN products p
		ON od.productid = p.productid
    WHERE o.customerid = c.customerid 
		AND p.unitprice >= 50  
) ORDER BY c.contactname;

SELECT DISTINCT e.title, e.firstname
FROM employees e
JOIN orders o 
	ON e.employeeid = o.employeeid
JOIN orderdetails od 
	ON o.orderid = od.orderid
JOIN products p 
	ON od.productid = p.productid
WHERE p.productname IN ('Gravad Lax', 'Mishi Kobe Niku');

SELECT e.firstname, c.companyname
FROM employees e
JOIN orders o 
	ON e.employeeid = o.employeeid
JOIN customers c 
	ON o.customerid = c.customerid
JOIN shippers s 
	ON o.shipvia = s.shipperid
WHERE s.companyname = 'Speedy Express'
  AND c.city = 'Bruxelles';

SELECT DISTINCT e.firstname, e.address, e.city, e.region
FROM employees e
JOIN orders o 
	ON e.employeeid = o.employeeid
WHERE o.shipcountry = 'Belgium';
