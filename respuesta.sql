SELECT
    p.ProductName
FROM public.Products p
JOIN public.OrderDetails od
    ON p.ProductID = od.ProductID
JOIN public.Orders o
    ON od.OrderID = o.OrderID
GROUP BY
    p.ProductID,
    p.ProductName
HAVING COUNT(DISTINCT o.EmployeeID) = (
    SELECT COUNT(*)
    FROM public.Employees
);




    SELECT c.ContactName
FROM public.Customers c
WHERE EXISTS (
    SELECT 1
    FROM public.Orders o
    JOIN public.OrderDetails od
        ON o.OrderID = od.OrderID
    WHERE o.CustomerID = c.CustomerID
)
AND NOT EXISTS (
    SELECT 1
    FROM public.Orders o
    JOIN public.OrderDetails od
        ON o.OrderID = od.OrderID
    WHERE o.CustomerID = c.CustomerID
      AND od.UnitPrice >= 50
);



    SELECT DISTINCT
    e.Title,
    e.FirstName,
    e.LastName
FROM public.Employees e
JOIN public.Orders o
    ON e.EmployeeID = o.EmployeeID
JOIN public.OrderDetails od
    ON o.OrderID = od.OrderID
JOIN public.Products p
    ON od.ProductID = p.ProductID
WHERE p.ProductName IN ('Gravad Lax', 'Mishi Kobe Niku');



    SELECT DISTINCT
    e.FirstName || ' ' || e.LastName AS EmployeeName,
    c.ContactName AS CustomerName
FROM public.Employees e
JOIN public.Orders o
    ON e.EmployeeID = o.EmployeeID
JOIN public.Customers c
    ON o.CustomerID = c.CustomerID
JOIN public.Shippers s
    ON o.ShipVia = s.ShipperID
WHERE s.CompanyName = 'Speedy Express'
  AND c.City = 'Brussels';



    SELECT DISTINCT 
    e.FirstName || ' ' || e.LastName AS name,
    e.Address,
    e.City,
    e.Region
FROM Employees e
INNER JOIN Orders o 
    ON e.EmployeeID = o.EmployeeID
WHERE o.ShipCountry = 'Belgium';