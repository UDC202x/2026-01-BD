select p.productname as "nombre del producto" from products p join orderdetails od on p.productid = od.productid join orders o on od.orderid = o.orderid group by p.productid, p.productname having count(distinct o.employeeid) = (select count(*) from employees);

select distinct companyName as "nombre del cliente" from customers c join orders o on c.customerid = o.customerid where c.customerid not in(select oo.customerid from orders oo join orderdetails od on oo.orderid = od.orderid where od.unitprice >= 50);

select distinct e.title as "cargo", e.firstname as "nombre" from employees e join orders o on e.employeeid = o.employeeid join orderdetails od on o.Orderid = od.Orderid join products p on p.productid = od.productid where p.productname in ('Gravad lax', 'Mishi Kobe Niku');

select distinct e.firstname as "nombre empleado", c.companyname as "nombre cliente" from employees e join orders o on e.employeeid = o.employeeid join customers c on o.customerid = c.customerid join shippers s on o.shipvia = s.shipperid where s.companyname = 'Speedy Express' and c.city = 'Bruxelles';

select distinct e.firstname as "nombre", e.address as "direccion", e.city as "ciudad", e.region as "region" from employees e join orders o on e.employeeid = o.employeeid where o.shipcountry = 'Belgium';
