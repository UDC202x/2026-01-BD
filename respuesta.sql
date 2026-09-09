--Punto 1.

SELECT
    p.ProductName
FROM
    Products p
WHERE
    p.ProductID IN (
        SELECT
            od.ProductID
        FROM
            OrderDetails od
                JOIN
            Orders o ON od.OrderID = o.OrderID
        GROUP BY
            od.ProductID
        HAVING
            COUNT(DISTINCT o.EmployeeID) = (SELECT COUNT(*) FROM Employees)
    );

--Punto 2.

SELECT
    CompanyName
FROM
    Customers c
WHERE
    NOT EXISTS (
        SELECT 1
        FROM Orders o
                 JOIN OrderDetails od ON o.OrderID = od.OrderID
        WHERE o.CustomerID = c.CustomerID
          AND od.UnitPrice >= 50
    );

-- Punto 3.

SELECT DISTINCT
    e.FirstName,
    e.LastName,
    e.Title
FROM
    Employees e
        INNER JOIN Orders o ON e.EmployeeID = o.EmployeeID
        INNER JOIN OrderDetails od ON o.OrderID = od.OrderID
        INNER JOIN Products p ON od.ProductID = p.ProductID
WHERE
    p.ProductName IN ('Gravad Lax', 'Mishi Kobe Niku');

-- Punto 4.

SELECT
    e.FirstName,
    e.LastName,
    c.CompanyName
FROM
    Employees e
        INNER JOIN Orders o ON e.EmployeeID = o.EmployeeID
        INNER JOIN Customers c ON o.CustomerID = c.CustomerID
        INNER JOIN Shippers s ON o.ShipVia = s.ShipperID
WHERE
    s.CompanyName = 'Speedy Express'
  AND c.City = 'Brussels';

-- Punto 5.

SELECT
    e.FirstName,
    e.LastName,
    e.Address,
    e.City,
    e.Region
FROM
    Employees e
        INNER JOIN
    Orders o ON e.EmployeeID = o.EmployeeID
WHERE
    o.ShipCountry = 'Belgium';
