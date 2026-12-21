--Task 1 – Basic SQL Operations

--1.1. Display all customers from Chennai.

select * 
from customers 
where city = 'Chennai';


--1.2. Find products whose price is greater than ₹1,000.

select product_name,price
from products 
where price >1000
order by price desc;


--1.3. Display orders placed during a particular month.

select * 
from orders
where order_date >= '2025-12-01' and order_date < '2026-01-01';


--1.4. Find customers whose names start with 'A'.

select customer_name
from customers
where customer_name ilike 'A%';


--1.5. Update the stock quantity of a particular product.

update products set stock = 50 
where product_name = 'Jacket';


--1.6. Delete cancelled test orders.

begin;

select * from orders 
where order_status = 'Cancelled';

delete from orders
where order_status = 'Cancelled';

commit;

















