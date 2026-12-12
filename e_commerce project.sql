create database E_commerce;

use E_commerce;




-- Customers
create table customers(
customer_id varchar(50)primary key,
gender varchar(50),
age int,
state varchar(100),
city varchar(100),
payment_method varchar(100),
total_order int,
total_money decimal(10,2) );

select * from customers;
SELECT COUNT(*) FROM customers;
DESC customers;



-- products 
create table products(
product_id varchar(100) primary key,
product_name varchar(100),
category varchar(150),
brand varchar(100),
price int,
stock_quantity int );


drop table products;

select * from products;
SELECT COUNT(*) FROM products;
DESC products;



-- Orders
create table orders(
order_id varchar(100) primary key,
customer_id varchar(100),
order_date varchar(100),
order_time varchar (100),
order_status varchar(100),
delievery_city varchar(100),
delievery_state varchar(100),
final_amount decimal(10,2)
);

UPDATE orders
SET order_date = STR_TO_DATE(order_date, '%d-%m-%Y');
ALTER TABLE orders
MODIFY COLUMN order_time TIME;


select * from orders;
select count(*) from orders;
desc orders;


-- order_items
create table order_items(
order_item varchar(50),
order_id varchar(50),
product_id varchar(50),
quantity int,
unit_price int,
discount_price decimal(10,2),
item_revenue decimal (10,2),
item_cost decimal(10,2),
profit decimal(10,2),

foreign key (order_id) references orders(order_id),
foreign key(product_id) references products(product_id) );

select * from order_items;
select count(*) from order_items;

desc order_items;

drop  table order_items;


-- payments 

CREATE TABLE payments (
payment_id VARCHAR(20),
order_id VARCHAR(20),
payment_method VARCHAR(50),
payment_status VARCHAR(30),
amount_paid DECIMAL(10,2),
transaction_fee DECIMAL(10,2),
refund_amount DECIMAL(10,2),
    
    foreign key (order_id) references orders(order_id));


select * from payments;

drop table payments;

select count(*) from payments;



-- returns
CREATE TABLE returns (
    return_id VARCHAR(50),
    order_id VARCHAR(100),
    customer_id VARCHAR(50),
    product_id VARCHAR(50),
    return_reason VARCHAR(100),
    refund_amount DECIMAL(10,2),
    return_status VARCHAR(50),

    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

select * from returns;


select count(*) from customers;
select count(*) from products;
select count(*) from orders;
select count(*) from order_items;
select count(*) from payments;
select count(*) from returns;


select * from customers;
select * from products;
select * from orders;
select * from order_items;
select * from payments;
select * from returns;




# 1.Display customer details along with their order IDs and order dates.

-- Basic Query 
select d.customer_id,d.gender,d.age,d.state,d.city,
e.order_id,e.order_date,e.order_time
from customers d,orders e
where d.customer_id = e.customer_id;

-- Clauses

select d.customer_id,d.gender,d.age,d.state,d.city,e.order_id,e.order_date,e.order_time
from customers d
inner join orders e on d.customer_id = e.customer_id order by e.order_date ;

-- sub Query 
select d.customer_id,d.gender,d.age,d.state,d.city,e.order_id,
e.order_date,e.order_time from customers d,
(select customer_id,order_id,order_date,order_time from orders)e where
d.customer_id = e.customer_id;

-- CTE
with orderdetails as (
select customer_id,order_id,order_date,order_time from orders)
select d.customer_id,d.gender,d.age,d.state,d.city, o.order_id, o.order_date,order_time from 
customers d inner join orderdetails o
on  d.customer_id = o.customer_id;



#2. Display customers whose age is greater than 30.

-- Basic query
select* from customers where age>30;

-- Clauses
select* from customers where age >30 order by age desc;

-- SubQuery
select*from customers where age in (select age from customers where age>30);

-- CTE
with customer_data as(select* from customers where age>30)
select*from customer_data;


#Q3. Find the total number of orders placed by each customer.

-- Basic Query
select customer_id,count(order_id)as total_orders from orders
group by customer_id;

-- Clauses
select customer_id,count(order_id) as total_orders from orders
group by customer_id order by total_orders desc;

-- SubQuery
SELECT *from (select customer_id,count(order_id) as total_orders from orders
group by customer_id) as order_summary;

-- CTE
with order_summary as(select customer_id,count(order_id)as total_orders from orders 
group by customer_id) select * from order_summary;

#4. Find the total number of customers in each state

-- Basic Query 
select state,count(*) as total_customers from customers 
group by state;

-- Clauses
select state,count(*) as total_customers
 from customers
group by state order by total_customers desc;

-- subquery
select * from (select state,count(*) as total_customers from customers
group by state) as state_summary;

-- CTE
with state_summary as(select state,count(*) as total_customers from customers
group by state) select * from state_summary;


#5. Find the total number of customers in each gender.

-- Basic query
select gender, count(*) as total_customers from customers
group by gender;

-- clauses 
select gender,count(*) as total_customers from customers
group by gender order by total_customers desc;

-- subquery 
select * from (select gender,count(*) as total_customers from customers 
group by gender) as gender_summary;

-- CTE
with gender_summary as (select gender,count(*) as total_customers from customers 
group by gender) select * from gender_summary;


#6. Find the total number of products in each category.

-- Basic Query 
select category,count(*) as product_category from products
group by category;

-- clauses
select category,count(*) as product_category from products
group by category order by product_category desc;

-- subquery
select * from ( select category,count(*) as product_categories from products
group by category) as product_summary;

-- CTE
with product_summary as(select category,count(*) as product_categories from products
group by category)
select * from product_summary;


#7. Display products whose price is greater than the average product price.

-- Basic query 
select * from products where price > (select avg(price) from products);

-- clauses
select * from products where price > (select avg(price) from products)
order by price desc;

-- subquery
select * from products where price > (select avg(price) from products);

-- CTE
with average_price as(
select avg(price) as avg_price from products)
select p.* from products p cross join average_price a 
where p.price > a.avg_price;

#8. Find products whose quantity is below their price.

-- Basic query
select * from products where stock_quantity < price;

-- clauses
select * from products where stock_quantity < price order by  stock_quantity desc;

-- subQuery 
select * from (select * from products where stock_quantity < price ) as low_stocks;

-- CTE
with low_stocks as (select*from products where stock_quantity < price) 
select * from low_stocks;

#9. Find the total number of customers using each payment method.

-- Basic query
select payment_method,count(*) as customers from payments group by payment_method;

-- Clauses
select payment_method,count(*) as customers from payments group by payment_method order by customers desc;

-- Subquery

select * from (select payment_method,count(*) as customers from payments group by payment_method) as customer_payments;

-- CTE
with customer_payment as (select payment_method,count(*)
 as customers from payments
 group by payment_method)
select * from customer_payment;

#10. Find the total number of orders placed on each date.

-- Basic Query
select order_date,count(order_id)as total_orders from orders group by order_date;

-- clauses
select order_date,count(order_id) as total_orders from orders group by order_date order by total_orders desc;

-- subquery 
select * from(select order_date,count(order_id) as total_orders from orders group by order_date) as total_orders;

-- CTE
with  total_orders as (select order_date,count(order_id) as total_orders from orders group by order_date)
select * from total_orders;

#11. Calculate the average product price for each category.

-- Basic Query
select category,avg(price)as avg_price from products group by category;

-- clauses
select category,avg(price) as avg_price from products group by category order by avg_price desc;

-- subQuery
select * from (select category,avg(price) as avg_price from products group by category) as Avg_price;

-- CTE
with Avg_price as (select category,avg(price) as avg_price from products group by category)
select * from Avg_price;

# 12. Display customers who have placed at least one order.

-- Basic Query 
select distinct c. * from customers c 
inner join orders o
on c.customer_id = o.customer_id;

-- Clauses
select distinct c.* from customers c 
inner join orders o
on c.customer_id = o.customer_id
order by customer_id desc;

-- subquery
select * from customers where customer_id in (select customer_id from orders);

-- CTE
WITH order_customers AS (
    SELECT DISTINCT customer_id
    FROM orders)
SELECT c.*
FROM customers c
INNER JOIN order_customers o
ON c.customer_id = o.customer_id;

#13. Find the highest-priced product.

-- Basic Query
select * from products order by price desc limit 1;

-- Clauses
select * from products where price is not null
 order by price desc limit 1;

-- subQuery 
select * from products where price = (select max(price) as max_price from products);

-- CTE
with max_price as (select * from products order by price desc limit 1)
select * from max_price;


#14. Display customers whose age is between 20 and 40.

-- Basic query 
select * from customers where age between 20 and 40;

-- Clauses 
select * from customers where age between 20 and 40 order by age ;

-- Subquery 
select * from (select * from customers where age between 20 and 40)  as age;

-- CTE
with age as( select * from customers where age between 20 and 40 ) 
select * from age;

#15. Display orders placed after 1 January 2025.

-- Basic Query
SELECT *FROM orders WHERE order_date > '2025-01-01';

-- Clauses
SELECT *FROM orders
WHERE order_date > '2025-01-01'
ORDER BY order_date desc;

-- SubQuery 
SELECT *FROM orders
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
    WHERE order_date > '2025-01-01');
    
-- CTE
WITH recent_orders AS (
    SELECT *
    FROM orders
    WHERE order_date > '2025-01-01')
SELECT * FROM recent_orders;

#16 Calculate the total revenue generated by each city.

-- Basic Query
SELECT c.city,
       SUM(oi.quantity * p.price) AS total_revenue
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
GROUP BY c.city
ORDER BY total_revenue DESC;

-- Subquery
SELECT city,
       total_revenue
FROM (
    SELECT c.city,
           SUM(oi.quantity * p.price) AS total_revenue
    FROM customers c
    JOIN orders o
    ON c.customer_id = o.customer_id
    JOIN order_items oi
    ON o.order_id = oi.order_id
    JOIN products p
    ON oi.product_id = p.product_id
    GROUP BY c.city
) AS t
WHERE total_revenue > (
    SELECT AVG(city_revenue)
    FROM (
        SELECT SUM(oi.quantity * p.price) AS city_revenue
        FROM customers c
        JOIN orders o ON c.customer_id = o.customer_id
        JOIN order_items oi ON o.order_id = oi.order_id
        JOIN products p ON oi.product_id = p.product_id
        GROUP BY c.city
    ) AS x
);

-- GROUP BY + HAVING

SELECT c.city,
       SUM(oi.quantity * p.price) AS total_revenue
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
GROUP BY c.city
HAVING SUM(oi.quantity * p.price) > 10000;

-- CTE
WITH city_sales AS (
    SELECT c.city,
           SUM(oi.quantity * p.price) AS total_revenue
    FROM customers c
    JOIN orders o
    ON c.customer_id = o.customer_id
    JOIN order_items oi
    ON o.order_id = oi.order_id
    JOIN products p
    ON oi.product_id = p.product_id
    GROUP BY c.city
)
SELECT *
FROM city_sales
ORDER BY total_revenue DESC;


# 17 Calculate the total number of returned orders for each state.

-- Basic Query
SELECT c.state,
       COUNT(DISTINCT r.order_id) AS returned_orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN returns r
ON o.order_id = r.order_id
GROUP BY c.state
ORDER BY returned_orders DESC;

-- SubQuery
SELECT state,
       returned_orders
FROM (
    SELECT c.state,
           COUNT(DISTINCT r.order_id) AS returned_orders
    FROM customers c
    JOIN orders o
    ON c.customer_id = o.customer_id
    JOIN returns r
    ON o.order_id = r.order_id
    GROUP BY c.state
) AS t
WHERE returned_orders > 0;

-- GROUP BY + HAVING
SELECT c.state,
       COUNT(DISTINCT r.order_id) AS returned_orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN returns r
ON o.order_id = r.order_id
GROUP BY c.state
HAVING COUNT(DISTINCT r.order_id) > 1;

-- CTE
WITH return_summary AS (
    SELECT c.state,
           COUNT(DISTINCT r.order_id) AS returned_orders
    FROM customers c
    JOIN orders o
    ON c.customer_id = o.customer_id
    JOIN returns r
    ON o.order_id = r.order_id
    GROUP BY c.state
)
SELECT *
FROM return_summary
ORDER BY returned_orders DESC;


#18 Display customers who purchased products from the Electronics category.

-- Basic query
SELECT DISTINCT
       c.customer_id,
       c.city,
       p.product_name,
       p.category
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
WHERE p.category = 'Electronics';

-- subQuery
SELECT customer_id, city
FROM customers
WHERE customer_id IN (
    SELECT o.customer_id
    FROM orders o
    JOIN order_items oi
    ON o.order_id = oi.order_id
    JOIN products p
    ON oi.product_id = p.product_id
    WHERE p.category = 'Electronics'
);

-- Group by 
SELECT c.customer_id,
       COUNT(DISTINCT p.product_id) AS total_products
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
WHERE p.category = 'Electronics'
GROUP BY c.customer_id
HAVING COUNT(DISTINCT p.product_id) >= 1;

-- CTE
WITH electronics_customers AS (
    SELECT DISTINCT o.customer_id
    FROM orders o
    JOIN order_items oi
    ON o.order_id = oi.order_id
    JOIN products p
    ON oi.product_id = p.product_id
    WHERE p.category = 'Electronics'
)
SELECT c.customer_id, c.city
FROM customers c
JOIN electronics_customers ec
ON c.customer_id = ec.customer_id;


#19 Which category has the highest average quantity sold per product?

-- Basic Query
SELECT
    p.category,
    AVG(s.total_quantity) AS avg_quantity_sold
FROM products p
JOIN (
    SELECT product_id, SUM(quantity) AS total_quantity
    FROM order_items
    GROUP BY product_id
) s
ON p.product_id = s.product_id
GROUP BY p.category
ORDER BY avg_quantity_sold DESC;

-- Subquery
SELECT
    category,
    AVG(total_quantity) AS avg_quantity_sold
FROM (
    SELECT
        p.category,
        oi.product_id,
        SUM(oi.quantity) AS total_quantity
    FROM products p
    JOIN order_items oi
        ON p.product_id = oi.product_id
    GROUP BY p.category, oi.product_id
) AS product_sales
GROUP BY category
ORDER BY avg_quantity_sold DESC;

-- GROUP BY 
SELECT p.category,AVG(s.total_quantity)
 AS avg_quantity_sold
FROM products p
JOIN (
    SELECT
        product_id,
        SUM(quantity) AS total_quantity
    FROM order_items
    GROUP BY product_id
) s
ON p.product_id = s.product_id
GROUP BY p.category
ORDER BY avg_quantity_sold DESC;