--Task 8 – Views and Stored Procedures

-- 8.1. Create a view for customer order details.

create view customer_order_details as
select
    c.customer_id,
    c.customer_name,
    c.city,
    o.order_id,
    o.order_date,
    o.order_status
from customers as c
inner join orders as o
    on c.customer_id = o.customer_id;

select * from customer_order_details;


-- 8.2. Create a view for monthly sales summary.

create view monthly_sales_summary as
select
    date_trunc('month', o.order_date) as sales_month,
    count(distinct o.order_id) as total_orders,
    sum(oi.quantity) as total_quantity_sold,
    round(sum(p.price * oi.quantity * (1 - oi.discount / 100)),2) as total_revenue
from orders as o
inner join order_items as oi
    on o.order_id = oi.order_id
inner join products as p
    on oi.product_id = p.product_id
group by date_trunc('month', o.order_date);

select *
from monthly_sales_summary
order by sales_month;



