-- UNDERSTANDING THE DATA :- 

-- select count(*) from orders;
-- select count(*) from customers;
-- select count(*) from order_items;
-- select count(*) from payments;
-- select count(*) from products;

-- select * from order_items;

-- CREATING AGGREGATED ORDER_ITEMS :-

-- create table order_items_agg as 
-- select order_id, sum(total_price) as total_order_value
-- from order_items
-- group by order_id;

-- select * from order_items_agg

-- NOW CREATE FACT TABLE :-

-- create table fact_orders as
-- select 
-- 	o.order_id, 
--     o.order_date, 
--     o.order_month,
--     c.customer_unique_id,
--     c.customer_city,
--     c.customer_state,
--     oi.total_order_value,
--     p.payment_value,
--     o.delivery_time,
--     o.is_late_delivery
-- from orders o
-- join customers c on o.customer_id = c.customer_id 
-- join order_items_agg oi on o.order_id = oi.order_id
-- join payments p on o.order_id = p.order_id;


-- select * from fact_orders;

-- VALIDATE FACT TABLE :- 
-- select count(*) from fact_orders;
-- select count(distinct order_id) from fact_orders;
-- As we can see both are same means do duplicated found.