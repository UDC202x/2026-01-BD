SELECT products.productname 
FROM products 
INNER JOIN orderdetails ON products.productid = orderdetails.productid
INNER JOIN orders ON orderdetails.orderid = orders.orderid
GROUP BY products.productid, products.productname
HAVING COUNT(DISTINCT orders.employeeid) = (SELECT COUNT(employees.employeeid) FROM employees);

SELECT customers.contactname 
FROM customers 
INNER JOIN orders ON customers.customerid = orders.customerid
INNER JOIN orderdetails ON orders.orderid = orderdetails.orderid
INNER JOIN products ON orderdetails.productid = products.productid
GROUP BY customers.customerid, customers.contactname
HAVING MAX(products.unitprice) < 50;

SELECT DISTINCT employees.title, employees.firstname AS primer_nombre, employees.lastname AS segundo_nombre
FROM employees 
INNER JOIN orders ON employees.employeeid = orders.employeeid
INNER JOIN orderdetails ON orders.orderid = orderdetails.orderid
INNER JOIN products ON orderdetails.productid = products.productid
WHERE products.productname IN ('Gravad Lax', 'Mishi Kobe Niku');

SELECT employees.firstname, employees.lastname, customers.contactname 
FROM orders
INNER JOIN employees ON orders.employeeid = employees.employeeid
INNER JOIN customers ON orders.customerid = customers.customerid
INNER JOIN shippers ON orders.shipvia = shippers.shipperid
WHERE shippers.companyname = 'Speedy Express' 
  AND (customers.city = 'Brussels' OR customers.city = 'Bruxelles');

SELECT DISTINCT employees.firstname, employees.lastname, employees.address, employees.city, employees.region 
FROM employees 
INNER JOIN orders ON employees.employeeid = orders.employeeid
WHERE orders.shipcountry = 'Belgium';