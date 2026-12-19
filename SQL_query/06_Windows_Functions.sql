--Task 5 – Window Functions

-- 5.1. Rank products based on total sales.

select p.product_name, round(sum(p.price * oi.quantity),2) as total_Sales,
dense_rank()over(order by round(sum(p.price * oi.quantity)) desc) as product_ranking_by_sales
from products as p
inner join order_items as oi
on p.product_id = oi.product_id
group by p.product_id
order by total_sales desc;

-- 5.2. Find the top 3 customers based on revenue.

select c.customer_name,round(sum(p.price * oi.quantity*(1-oi.discount/100)),2) as total_revenue,
dense_rank() over(order by sum(p.price * oi.quantity*(1-oi.discount/100))desc) as rnk_number
from customers as c
Inner join orders as o
on c.customer_id = o.customer_id

inner join order_items as oi
on oi.order_id = o.order_id

Inner join products as p  
on oi.product_id = p.product_id

group by c.customer_id,c.customer_name
order by total_revenue desc
limit 3;


-- 5.3. Calculate running total of daily sales.


with daily_sales as (
	select 
		o.order_date,
		round(sum(p.price*oi.quantity * (1-oi.discount/100)),2) as total_sales
		from orders as o
inner join order_items as oi
	on o.order_id = oi.order_id
inner join products as p
	on oi.product_id= p.product_id
	group by o.order_date
)

select 
	order_date,
	total_sales,
	round (sum(total_sales) over(order by order_date rows between unbounded preceding and current row),2) as running_total
from daily_sales	
order by order_date;


-- 5.4. Assign row numbers to orders based on order date for each customer.

with customer_data as (
select o.order_date,
		o.order_id,
		c.customer_name
from customers as c
inner join orders as o
on c.customer_id = o.customer_id

)

select row_number() over (order by order_date) as row_num,
order_date,
order_id,
customer_name
from customer_data
order by order_date asc;



-- 5.5. Find each product's sales contribution within its category.

with product_sales  as (
select p.product_name,
		p.category,
		round(sum(p.price*oi.quantity * (1-oi.discount/100)),2) as total_sales
from products as p
inner join order_items as oi
on oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.category
)

select product_name,
	category,
	total_sales,
	ROUND(total_sales * 100.0 / sum(total_sales) over (partition by category),2) as sales_contribution_percentage
from product_sales
order by category, sales_contribution_percentage desc;



		




