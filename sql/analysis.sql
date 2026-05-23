-- 1.Total Revenue
-- select round(sum(payment_value),2) as total_revenue 
-- from fact_orders;

-- 2.Total Orders
-- select count(order_id) as total_orders 
-- from fact_orders;

-- 3.Average Order Value(AOV)
-- select avg(payment_value) as avg_order_value 
-- from fact_orders;

-- 4.Total Customers
-- select count(distinct customer_unique_id) as total_customers 
-- from fact_orders

-- 5.Monthly Revenue
-- select order_month, round(sum(payment_value),2) as revenue
-- from fact_orders
-- group by order_month
-- order by order_month;


-- 6.Monthly Growth
-- select *, 
-- 	round((rev-prev_rev)/prev_rev*100,2) as growth
-- from 
--     (select order_month, 
-- 	sum(payment_value) as rev,
--     lag(sum(payment_value)) over(order by order_month) as prev_rev
-- from fact_orders
-- group by order_month)t;

-- 7.Cumulative Revenue
-- select order_month, 
-- 	sum(payment_value) as rev, 
--     sum(sum(payment_value)) over(order by order_month) as cumulative_revenue
-- from fact_orders
-- group by order_month;

-- 8.Repeat vs One-Time Customers
-- select 
-- case 
-- 	when order_count = 1 then 'One-Time'
--     else 'Repeat'
--     end as customer_type,
--     count(customer_unique_id) as customers
-- from
-- (select customer_unique_id, 
-- 	count(order_id) as order_count
-- from fact_orders
-- group by customer_unique_id)t
-- group by customer_type;

-- 9.Customer Ranking
-- select 
--     customer_unique_id,
--     sum(payment_value) as total_spent,
--     rank() over (order by sum(payment_value) desc) as rank_
-- from fact_orders
-- group by customer_unique_id;

-- 10.Revenue by Category
-- select p.category, 
-- 	round(sum(o.total_price),2) as revenue
-- from order_items o
-- join products p on o.product_id = p.product_id
-- group by p.category;

-- 11.Category Ranking
-- select p.category, 
-- 	sum(o.total_price) as revenue, 
--     rank() over(order by sum(o.total_price) desc) as rank_
-- from products p
-- join order_items o on p.product_id = o.product_id
-- group by p.category;

-- 12.Average Delivery Time
-- select avg(delivery_time) as avg_delivery_time
-- from fact_orders;

-- 13.Late Delivery (in percentage)
-- select round(sum(is_late_delivery) / count(*) *100, 2) as late_percentage
-- from fact_orders;

-- 14.Delivery by City

-- select customer_city, 
-- 	avg(delivery_time) as avg_delivery
-- from fact_orders
-- group by customer_city
-- order by avg_delivery desc;
