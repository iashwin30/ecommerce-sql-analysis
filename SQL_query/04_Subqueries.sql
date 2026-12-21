--Task 4 – Subqueries
-- 4.1. Find products whose price is greater than the average product price.

select product_name,price
from products 
where price >
(select avg(price)
from products);


-- 4.2. Find customers who placed more orders than the average number of orders per customer.

select c.customer_id,c.customer_name,
count(o.order_id) as total_orders
from customers as c
inner join orders as o
on c.customer_id = o.customer_id
group by c.customer_id
having count(o.order_id)>=(

select round (avg (order_count))
from(
select count(order_id) as order_count
from orders
group by customer_id) as customer_orders
)
order by total_orders desc;

-- 4.3. Find the second-highest product price.

select product_name, price
from products
where price < (
select max(price)
from products)
order by price desc
limit 1;


-- 4.4. Find customers who have placed at least one order.

select customer_name,
		total_orders
from ( 
select c.customer_name, 
count (o.order_id) as total_orders
from customers as c
inner join orders as o
on c.customer_id = o.customer_id
group by c.customer_id) as customer_orders
where total_orders >=1;


-- 4.5. Find products that have never been ordered

SELECT product_id,product_name
FROM products
WHERE product_id NOT IN
(
    SELECT product_id
    FROM order_items
);