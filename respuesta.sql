SELECT p.productname from products p
join orderdetails od on p.productid = od.productid
join orders o on od.orderid = o.orderid
GROUP BY p.productid, p.productname
HAVING COUNT(Distinct o.employeeid) = (select count(*) from employees);

Select distinct c.companyname
from customers c where not exists (
    select 1 
    from orders o 
    join orderdetails od on o.orderid = od.orderid
    join products p on od.productid = p.productid
    where o.customerid = c.customerid and p.unitprice >= 50
);

SELECT DISTINCT e.Title, e.FirstName || ' ' || e.LastName AS empleado
FROM Employees e
JOIN Orders o ON e.EmployeeID = o.EmployeeID
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
WHERE p.ProductName IN ('Gravad lax', 'Mishi Kobe Niku');

SELECT e.FirstName || ' ' || e.LastName AS empleado,
       c.CompanyName AS cliente
FROM Orders o
JOIN Employees e ON o.EmployeeID = e.EmployeeID
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Shippers s ON o.ShipVia = s.ShipperID
WHERE s.CompanyName = 'Speedy Express'
  AND c.City = 'Brussels';

SELECT DISTINCT
       e.FirstName || ' ' || e.LastName AS empleado,
       e.Address,
       e.City,
       e.Region
FROM Employees e
JOIN Orders o ON e.EmployeeID = o.EmployeeID
WHERE o.ShipCountry = 'Belgium';