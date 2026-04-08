-- Select the name of the products sold by all employees

select p.productname
from products p
join orderdetails od on p.productid = od.productid
join orders o on od.orderid = o.orderid
group by p.productid, p.productname
having count(distinct o.employeeid) = (select count(*) from employees);


-- Select the name of the customers who purchased only products with a price less than 50

select c.companyname
from customers c
join orders o on c.customerid = o.customerid
join orderdetails od on o.orderid = od.orderid
join products p on od.productid = p.productid
group by c.customerid, c.companyname
having max(p.unitprice) < 50;


-- Select the title and name of the employees who have sold at least one of the 'Gravad Lax'
-- or 'Mishi Kobe Niku' products.

select distinct e.title, e.firstname
from employees e
join orders o on e.employeeid = o.employeeid
join orderdetails od on o.orderid = od.orderid
join products p on od.productid = p.productid
where p.productname in ('Gravad lax', 'Mishi Kobe Niku');


-- Select the employee name and customer name for orders sent by Speedy Express to customers Living in Brussels.

select e.firstname, c.companyname
from employees e
join orders o on e.employeeid = o.employeeid
join customers c on o.customerid = c.customerid
join shippers s on o.shipvia = s.shipperid
where s.companyname = 'Speedy Express'
and c.city = 'Bruxelles';


-- Select the name, address, city and region of the employees who have placed orders for delivery in Belgium.

select distinct e.firstname, e.address, e.city, e.region
from employees e
join orders o on e.employeeid = o.employeeid
where o.shipcountry = 'Belgium';