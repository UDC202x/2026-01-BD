SELECT p.ProductName
FROM Products p
WHERE NOT EXISTS (
    SELECT 1
    FROM Employees e
    WHERE NOT EXISTS (
        SELECT 1
        FROM Orders o
        JOIN OrderDetails od ON od.OrderID = o.OrderID
        WHERE od.ProductID = p.ProductID
          AND o.EmployeeID = e.EmployeeID
    )
);


SELECT c.contactname
 FROM customers c
 WHERE EXISTS (
 SELECT 1 FROM orders o WHERE o.customerid = c.customerid)
 AND NOT EXISTS (
 SELECT 1 FROM orders o JOIN orderdetails od ON od.orderid = o.orderid
 JOIN products p ON p.productid = od.productid
 WHERE o.customerid = c.customerid AND p.unitprice >= 50)
 ORDER BY c.contactname; 


SELECT c.companyname
 FROM customers c
 WHERE EXISTS (
 SELECT 1 FROM orders o WHERE o.customerid = c.customerid)
 AND NOT EXISTS (
 SELECT 1 FROM orders o JOIN orderdetails od ON od.orderid = o.orderid
 JOIN products p ON p.productid = od.productid
 WHERE o.customerid = c.customerid AND p.unitprice >= 50)
 ORDER BY c.companyname;


SELECT DISTINCT e.title, e.firstname, e.lastname
 FROM employees e
 JOIN orders o ON o.employeeid = e.employeeid
 JOIN orderdetails od ON od.orderid = o.orderid
 JOIN products p ON p.productid = od.productid
 WHERE p.productname IN ('Gravad lax', 'Mishi Kobe Niku')
 ORDER BY e.lastname, e.firstname;


SELECT e.firstname, e.lastname, c.contactname
 FROM orders o
 JOIN employees e ON e.employeeid = o.employeeid
 JOIN customers c ON c.customerid = o.customerid
 JOIN shippers s ON s.shipperid = o.shipvia
 WHERE s.companyname = 'Speedy Express' AND c.city = 'Bruxelles'
 ORDER BY e.lastname, c.contactname; 

 
