--Task 2 – Aggregate Functions
--2.1. Calculate total revenue.

select round (sum(p.price * oi.quantity),2) as total_revenue
from products as p
inner join order_items as oi
on p.product_id = oi.product_id;


--2.2. Find the average product price.


select round (avg(price),2) as product_price
from products;


--2.3. Count the total number of orders.

select count(item_id) from order_items;


--2.4. Find the highest-selling product.

select p.product_name, sum(oi.quantity) as total_quantity
from products as p
inner join order_items as oi
on p.product_id = oi.product_id
group by p.product_id,p.product_name
order by total_quantity desc
limit 1;


--2.5. Calculate total sales category-wise.

select p.category, round(sum(p.price * oi.quantity* (1- oi.discount/100)),2) as total_sales
from products as p
inner join order_items as oi
on p.product_id = oi.product_id
group by p.category
order by total_sales desc;


--2.6. Find the total orders placed by each customer.

select customer_id, count(*) as total_orders
from orders
group by customer_id
order by total_orders desc;









