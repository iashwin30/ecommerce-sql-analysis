-- Task 7 – CASE WHEN


-- 7.1. Categorize customers based on their purchase amount:
		--○ Above ₹50,000 – Premium
		--○ ₹20,000–₹50,000 – Regular
		--○ Below ₹20,000 – Basic


select c.customer_name,
	round(coalesce(sum(p.price*oi.quantity *(1-oi.discount /100)),0),2) as total_purchases,
	case
		when coalesce(sum(p.price*oi.quantity *(1-oi.discount /100)),0) > 50000 then 'Premium'
		when coalesce(sum(p.price*oi.quantity *(1-oi.discount /100)),0) >= 20000 then 'Regular'
		else 'Basic'
		end as customer_category

from customers as c
left join orders as o
on c.customer_id = o.customer_id
left join order_items as oi
on oi.order_id = o.order_id
left join products as p
on oi.product_id = p.product_id

group by c.customer_id,c.customer_name
order by total_purchases desc;


-- 7.2. Categorize products based on price.

select
    product_id,
    product_name,
    price,
    case
        when price > 50000 THEN 'Premium'
        when price >= 20000 THEN 'Mid-Range'
        else 'Budget'
    end as price_category
from products
order by price desc;


-- 7.3. Display payment status as Successful, Failed or Pending.

select
    payment_id,
    order_id,
    payment_method,
    amount,
    case
        when payment_status = 'Successful' then 'Successful'
        when payment_status = 'Failed' then 'Failed'
        when payment_status = 'Pending' then 'Pending'
        else 'Unknown'
    end as payment_category
from payments;


-- 7.4. Categorize orders based on delivery status.

select
    order_id,
    order_date,
    order_status,
    case
        when order_status = 'Delivered' then 'Completed'
        when order_status = 'Shipped' then 'In Transit'
        when order_status = 'Processing' then 'Processing'
        when order_status = 'Cancelled' then 'Cancelled'
        when order_status = 'Failed' then 'Failed'
        else 'Unknown'
    end as delivery_category
from orders;







