--Task 3 – Joins

-- 3.1. Display customer names along with their order details.

select c.customer_name,
	o.order_id,
	o.order_date,
	o.order_status
from customers as c
inner join orders as o
on c.customer_id = o.customer_id;

-- 3.2. Display product names and their quantities sold.

select p.product_name,sum(oi.quantity) as Quantity_Sold
from products as p
inner join order_items as oi
on p.product_id=oi.product_id
group by p.product_name
order by Quantity_sold desc;

-- 3.3. Find customers who have never placed an order.

select c.customer_name,
	count(o.order_id) as Total_orders
from customers as c
left join orders as o
on c.customer_id = o.customer_id
group by c.customer_id,c.customer_name
having count(o.order_id)=0;


-- 3.4. Display order details along with payment information.

select o.order_id,
	o.order_date,
	o.order_status,
	p.payment_id,
	p.payment_method,
	p.payment_status
from orders as o
inner join payments as p
on o.order_id = p.order_id
order by amount desc;


-- 3.5. Generate a complete report containing customer, product, order and payment details.

select 
	o.order_id,
	c.customer_id,
	c.customer_name,
	c.city,
	c.email,
	o.order_date,
	p.product_id,
	p.product_name,
	p.category,
	p.price,
	oi.quantity,
	oi.discount,
	(p.price * oi.quantity) as gross_amount,
	round((p.price * oi.discount)) as discount_amt,
	round((p.price * oi.quantity) - (p.price * oi.discount))as net_sales,
	o.order_status,
	g.payment_method,
	g.amount as payment_amt,
	g.payment_status

from customers as c

inner join orders as o
on c.customer_id = o.customer_id

inner join order_items as oi
on o.order_id = oi.order_id

inner join products as p
on oi.product_id = p.product_id

inner join payments as g
on o.order_id= g.order_id

order by o.order_date desc;










