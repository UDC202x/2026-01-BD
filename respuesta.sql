SELECT Products.ProductName
FROM Products
JOIN OrderDetails
    ON Products.ProductID = OrderDetails.ProductID
JOIN Orders
    ON OrderDetails.OrderID = Orders.OrderID
GROUP BY Products.ProductID, Products.ProductName
HAVING COUNT(DISTINCT Orders.EmployeeID) = (
    SELECT COUNT(*)
    FROM Employees
);

SELECT Customers.ContactName
FROM Customers
JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID
JOIN OrderDetails
    ON Orders.OrderID = OrderDetails.OrderID
JOIN Products
    ON OrderDetails.ProductID = Products.ProductID
GROUP BY Customers.CustomerID, Customers.ContactName
HAVING MAX(Products.UnitPrice) < 50;

SELECT DISTINCT Employees.Title,
       Employees.FirstName,
       Employees.LastName
FROM Employees
JOIN Orders
    ON Employees.EmployeeID = Orders.EmployeeID
JOIN OrderDetails
    ON Orders.OrderID = OrderDetails.OrderID
JOIN Products
    ON OrderDetails.ProductID = Products.ProductID
WHERE Products.ProductName IN ('Gravad Lax', 'Mishi Kobe Niku');

SELECT DISTINCT
       Employees.FirstName,
       Employees.LastName,
       Customers.ContactName
FROM Employees
JOIN Orders
    ON Employees.EmployeeID = Orders.EmployeeID
JOIN Customers
    ON Orders.CustomerID = Customers.CustomerID
JOIN Shippers
    ON Orders.ShipVia = Shippers.ShipperID
WHERE Shippers.CompanyName = 'Speedy Express'
  AND Orders.ShipCity = 'Bruxelles';

SELECT DISTINCT
       Employees.FirstName,
       Employees.LastName,
       Employees.Address,
       Employees.City,
       Employees.Region
FROM Employees
JOIN Orders
    ON Employees.EmployeeID = Orders.EmployeeID
WHERE Orders.ShipCountry = 'Belgium';