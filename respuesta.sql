SELECT p.productname
FROM products p
JOIN orderdetails od ON p.productid = od.productid
JOIN orders o ON od.orderid = o.orderid
GROUP BY p.productid, p.productname
HAVING COUNT(DISTINCT o.employeeid) = (
    SELECT COUNT(*) FROM employees
);


select  
c.contactname 
from customers as c inner join orders as o on o.customerid = c.customerid 
inner join orderdetails od on od.orderid = o.orderid 
inner join products as p on p.productid = od.productid 
where p.unitprice < 50 
group by c.customerid;


select
e.title, e.firstname
from employees as e
inner join orders as o on e.employeeid = o.employeeid
inner join orderdetails as od on od.orderid = o.orderid
inner join products as p on p.productid = od.productid
where p.productname in ('Gravad Lax', 'Mishi Kobe Niku');


select  
e.firstname, c.contactname 
from orders as o 
inner join customers as c on o.customerid = c.customerid 
inner join employees as e on o.employeeid = e.employeeid 
where o.shipname = 'Speedy Express' and c.city = 'Bruxelles';


select  
e.firstname, e.city, e.address, e.region 
from employees as e 
inner join orders as o on o.employeeid = e.employeeid 
where o.shipregion = 'Belgium';
