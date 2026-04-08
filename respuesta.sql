SELECT ProductName as Product FROM `Products` as p
JOIN `OrderDetails` as od ON p.ProductID = od.ProductID
JOIN `Orders` as o ON o.OrderID = od.OrderID
GROUP BY p.`ProductID`, p.`ProductName`
HAVING COUNT(DISTINCT o.`EmployeeID`) = (SELECT COUNT(*) FROM `Employees`);
SELECT c.`ContactName`
FROM Customers AS c
JOIN Orders AS o ON o.CustomerID = c.CustomerID
JOIN OrderDetails AS od ON od.OrderID = o.OrderID
WHERE od.UnitPrice < 50;
SELECT DISTINCT e.`Title`, e.`FirstName`, e.`LastName`
FROM `Employees` as e
JOIN `Orders` as o ON e.`EmployeeID` = o.`EmployeeID`
JOIN `OrderDetails` as od ON od.`OrderID` = o.`OrderID`
JOIN `Products` as p ON p.`ProductID` = od.`ProductID`
WHERE p.`ProductName` = "Gravad Lax" or p.`ProductName` = "Mishi Kobe Niku";
SELECT e.`FirstName`, e.`LastName`, c.`ContactName`
FROM `Orders` as o
JOIN `Customers` as c ON o.CustomerID = c.CustomerID
JOIN `Employees` as e ON e.EmployeeID = o.EmployeeID
JOIN `Shippers` as s ON s.ShipperID = o.ShipVia
WHERE c.City = 'Bruxelles' AND s.`CompanyName` = "Speedy Express";
SELECT DISTINCT e.`FirstName`, e.`LastName`, e.`Address`, e.`City`, e.`Region` FROM `Employees` as e
JOIN `Orders` as o ON e.EmployeeID = o.EmployeeID
WHERE o.`ShipCountry` = "Belgium";