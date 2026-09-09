SELECT p.ProductName
FROM Products p
WHERE NOT EXISTS (
    SELECT 1
    FROM Employees e
    WHERE NOT EXISTS (
        SELECT 1
        FROM Orders o
        JOIN OrderDetails od ON od.OrderID = o.OrderID
        WHERE o.EmployeeID = e.EmployeeID
          AND od.ProductID = p.ProductID
    )
);

SELECT c.CompanyName
FROM Customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM Orders o
    JOIN OrderDetails od ON od.OrderID = o.OrderID
    JOIN Products p ON p.ProductID = od.ProductID
    WHERE o.CustomerID = c.CustomerID
      AND p.UnitPrice >= 50
)
AND EXISTS (
    SELECT 1
    FROM Orders o
    WHERE o.CustomerID = c.CustomerID
);


SELECT DISTINCT e.Title, e.FirstName, e.LastName
FROM Employees e
JOIN Orders o ON o.EmployeeID = e.EmployeeID
JOIN OrderDetails od ON od.OrderID = o.OrderID
JOIN Products p ON p.ProductID = od.ProductID
WHERE p.ProductName IN ('Gravad lax', 'Mishi Kobe Niku');



SELECT e.firstname, e.lastname, c.contactname
FROM orders o
JOIN employees e ON e.employeeid = o.employeeid
JOIN customers c ON c.customerid = o.customerid
JOIN shippers s ON s.shipperid = o.shipvia
WHERE s.companyname = 'Speedy Express' AND c.city = 'Bruxelles'
ORDER BY e.lastname, c.contactname;

SELECT DISTINCT e.FirstName, e.LastName, e.Address, e.City, e.Region
FROM Employees e
JOIN Orders o ON o.EmployeeID = e.EmployeeID
WHERE o.ShipCountry = 'Belgium';
