-- Table Creation

-- 1. customers

create table customers (
    customer_id varchar(6) primary key,
    customer_name varchar(100) not null,
    city varchar(75) not null,
    email varchar(150) not null unique
);

-- 2. Products


DROP TABLE IF EXISTS products;

create table products (
    product_id varchar(6) primary key,
    product_name varchar(150) not null,
    category varchar(75) not null,
    price numeric(12,2) not null check (price >= 0),
    stock int not null DEFAULT 0 check (stock >= 0)
);


-- 3. Orders
-- One customer can place multiple orders.

create table orders (
	order_id varchar(6) primary key,
    customer_id varchar(6) not null references customers(customer_id),
    order_date date not null,
    order_status varchar(20) not null
        CHECK (order_status IN ('Delivered', 'Processing', 'Shipped', 'Failed', 'Cancelled'))
);


--4. Order_Items
create table order_items (
    item_id varchar(6) primary key,
    order_id varchar(6) not null references orders(order_id),
    product_id varchar(6) not null references products (product_id),
    quantity int not null check (quantity > 0),
    discount numeric(5,2) not null default 0 check (discount >= 0)
	);



-- 5. Payments
-- An order can have a payment record associated with it.

create table payments (
    payment_id varchar(6) primary key,
    order_id varchar(6) not null references orders(order_id),
    payment_method varchar(30) not null,
    amount numeric (12,2) not null CHECK (amount >= 0),
    payment_status varchar(20) not null
        check (payment_status in ('Successful', 'Failed', 'Pending'))
		);


SELECT
    (SELECT COUNT(*) FROM customers)   AS customers,
    (SELECT COUNT(*) FROM products)    AS products,
    (SELECT COUNT(*) FROM orders)      AS orders,
    (SELECT COUNT(*) FROM order_items) AS order_items,
    (SELECT COUNT(*) FROM payments)    AS payments;

