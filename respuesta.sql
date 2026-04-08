SELECT p.ProductName
FROM Products p
WHERE NOT EXISTS (
    SELECT e.EmployeeID
    FROM Employees e
    WHERE NOT EXISTS (
        SELECT od.OrderID
        FROM Orders o
        JOIN OrderDetails od ON o.OrderID = od.OrderID
        WHERE o.EmployeeID = e.EmployeeID
        AND od.ProductID = p.ProductID
    )
);

SELECT DISTINCT c.CompanyName
FROM Customers c
WHERE c.CustomerID NOT IN (
    SELECT o2.CustomerID
    FROM Orders o2
    JOIN OrderDetails od ON o2.OrderID = od.OrderID
    JOIN Products p ON od.ProductID = p.ProductID
    WHERE p.UnitPrice >= 50
);

SELECT DISTINCT e.Title, e.FirstName
FROM Employees e
JOIN Orders o ON e.EmployeeID = o.EmployeeID
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
WHERE p.ProductName IN ('Gravad lax', 'Mishi Kobe Niku');

SELECT e.FirstName || ' ' || e.LastName AS EmployeeName,
       c.CustomerID
FROM Orders o
JOIN Employees e ON o.EmployeeID = e.EmployeeID
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Shippers s ON o.ShipVia = s.ShipperID
WHERE s.CompanyName = 'Speedy Express'
AND c.City = 'Bruxelles';

SELECT DISTINCT e.FirstName || ' ' || e.LastName AS EmployeeName,
       e.Address,
       e.City,
       e.Region
FROM Employees e
JOIN Orders o ON e.EmployeeID = o.EmployeeID
WHERE o.ShipCountry = 'Belgium';