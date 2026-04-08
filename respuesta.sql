SELECT DISTINCT p.ProductName
FROM Products p
INNER JOIN OrderDetails od ON p.ProductID = od.ProductID;

SELECT c.CompanyName, c.ContactName
FROM Customers c
WHERE c.CustomerID NOT IN (
    SELECT DISTINCT o.CustomerID
    FROM Orders o
    INNER JOIN OrderDetails od ON o.OrderID = od.OrderID
    WHERE od.UnitPrice >= 50
);

SELECT DISTINCT 
    e.Title, 
    e.FirstName, 
    e.LastName
FROM Employees e
INNER JOIN Orders o ON e.EmployeeID = o.EmployeeID
INNER JOIN OrderDetails od ON o.OrderID = od.OrderID
INNER JOIN Products p ON od.ProductID = p.ProductID
WHERE p.ProductName IN ('Gravad Lax', 'Mishi Kobe Niku');

SELECT 
    CONCAT(e.FirstName, ' ', e.LastName) AS EmployeeName,
    c.ContactName AS CustomerName
FROM Orders o
INNER JOIN Employees e ON o.EmployeeID = e.EmployeeID
INNER JOIN Customers c ON o.CustomerID = c.CustomerID
INNER JOIN Shippers s ON o.ShipVia = s.ShipperID
WHERE s.CompanyName = 'Speedy Express'
  AND c.City = 'Bruxelles';

SELECT DISTINCT 
    e.FirstName, 
    e.LastName, 
    e.Address, 
    e.City, 
    e.Region
FROM Employees e
INNER JOIN Orders o ON e.EmployeeID = o.EmployeeID
WHERE o.ShipCountry = 'Belgium';