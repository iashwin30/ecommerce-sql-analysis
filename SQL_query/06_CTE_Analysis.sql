-- Task 6 – CTE

-- 6.1. Find the top 5 customers based on total purchase amount.

with customer_data as (

select c.customer_id,
	c.customer_name,
	sum(p.price * oi.quantity * (1-oi.discount/100)) as total_purchase
from customers as c
inner join orders as o
on c.customer_id = o.customer_id
inner join order_items as oi
on o.order_id = oi.order_id
inner join products as p
on oi.product_id = p.product_id
group by c.customer_id,c.customer_name

)

select customer_name,
	round (total_purchase,2) as total_purchase
from customer_data
order by total_purchase desc
limit 5;


-- 6.2. Calculate monthly revenue.

with monthly_sales as (
    select
        date_trunc('month', o.order_date) AS sales_month,
        sum(p.price * oi.quantity * (1 - oi.discount / 100)) as total_revenue
    from orders as o
    inner join order_items as oi
        on o.order_id = oi.order_id
    inner join products as p
        on oi.product_id = p.product_id
    group by date_trunc('month', o.order_date)
)

select
    to_char(sales_month, 'YYYY-MM') as month,
    round (total_revenue, 2) as monthly_revenue
from monthly_sales
order by sales_month;


-- 6.3. Identify customers who placed more than 3 orders.

with customer_orders as (
    select
        c.customer_id,
        c.customer_name,
        count(o.order_id) as total_orders
    from customers as c
    inner join orders as o
        on c.customer_id = o.customer_id
    group by c.customer_id, c.customer_name
)

select
    customer_name,
    total_orders
from customer_orders
where total_orders > 3
order by total_orders desc;

-- As there are no customers who are placed more than 3 orders in the dataset.


-- 6.4. Find category-wise sales performance.

with category_sales as (
    select
        p.category,
        count(distinct o.order_id) as total_orders,
        sum(oi.quantity) as total_quantity_sold,
        round(sum(p.price * oi.quantity * (1 - oi.discount / 100)), 2) as total_revenue
    from products as p
    inner join order_items as oi
        on p.product_id = oi.product_id
    inner join orders as o
        on oi.order_id = o.order_id
    group by p.category
)

select
    category,
    total_orders,
    total_quantity_sold,
    total_revenue
from category_sales
order by total_revenue desc;