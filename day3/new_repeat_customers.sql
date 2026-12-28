-- Find the number of new and reapeat customers

USE CATALOG interview_prep;
USE SCHEMA practice;

-- create table customer_orders (
-- order_id integer,
-- customer_id integer,
-- order_date date,
-- order_amount integer
-- );


-- insert into customer_orders values(1,100,cast('2022-01-01' as date),2000),(2,200,cast('2022-01-01' as date),2500),(3,300,cast('2022-01-01' as date),2100)
-- ,(4,100,cast('2022-01-02' as date),2000),(5,400,cast('2022-01-02' as date),2200),(6,500,cast('2022-01-02' as date),2700)
-- ,(7,100,cast('2022-01-03' as date),3000),(8,400,cast('2022-01-03' as date),1000),(9,600,cast('2022-01-03' as date),3000);

-- select * from customer_orders

WITH cte AS
(
SELECT 
    customer_id,
    MIN(order_date) AS first_order_date
FROM customer_orders a
GROUP BY customer_id
)

SELECT 
    order_date,
    SUM(CASE WHEN  order_date = first_order_date THEN 1 ELSE 0 END) AS new_customer,
    SUM(CASE WHEN  order_date > first_order_date THEN 1 ELSE 0 END) AS repeat_customer
    FROM cte a
 JOIN customer_orders b
ON a.customer_id = b.customer_id
    GROUP BY order_date
    ORDER BY order_date;