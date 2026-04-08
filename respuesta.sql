
-- Seleccionar el nombre de los productos que han sido pedidos por todos los empleados
SELECT p.ProductName AS Producto
FROM Products p
JOIN OrderDetails od ON p.ProductID = od.ProductID
JOIN Orders o ON od.OrderID = o.OrderID
GROUP BY p.ProductID, p.ProductName
HAVING COUNT(DISTINCT o.EmployeeID) = (SELECT COUNT(*) FROM Employees);


-- Seleccionar los nombres de los clientes que an comprado solo productos con un precio menor a 50
SELECT c.CompanyName AS Cliente
FROM Customers c
WHERE NOT EXISTS (
    SELECT 1 FROM Orders o
    JOIN OrderDetails od ON o.OrderID = od.OrderID
    JOIN Products p ON od.ProductID = p.ProductID
    WHERE o.CustomerID = c.CustomerID AND p.UnitPrice >= 50);


-- Seleccionar el cargo y el nombre de los empleados que hayan vendido al menos uno de los productos 'Gravad Lax' o 'Mishi Kobe Niku'
SELECT DISTINCT e.Title AS Cargo, CONCAT(e.FirstName, ' ', e.LastName) AS Empleado
FROM Employees e
JOIN Orders o ON e.EmployeeID = o.EmployeeID
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
WHERE p.ProductName IN ('Gravad Lax', 'Mishi Kobe Niku');


-- Seleccionar el nombre del empleado y el nombre del cliente para los pedidos enviados por Speedy Express a clientes que viven en Bruselas
SELECT CONCAT(e.FirstName, ' ', e.LastName) AS Empleado, c.CompanyName AS Cliente
FROM Orders o
JOIN Employees e ON o.EmployeeID = e.EmployeeID
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Shippers s ON o.ShipVia = s.ShipperID
WHERE s.CompanyName = 'Speedy Express' AND c.City = 'Bruxelles';


-- Seleccionar el nombre, la dirección, la ciudad y la región de los empleados que han realizado pedidos con entrega en Bélgica
SELECT DISTINCT CONCAT(e.FirstName, ' ', e.LastName) AS Empleado, e.Address AS Direccion, e.City AS Ciudad, e.Region AS Region
FROM Employees e
JOIN Orders o ON e.EmployeeID = o.EmployeeID
WHERE o.ShipCountry = 'Belgium';


