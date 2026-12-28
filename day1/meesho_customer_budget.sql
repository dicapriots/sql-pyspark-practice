-- MEESHO HACKERRANK ONLINE SQL TEST
-- find how many products falls into customer budget along with list of products
--In case of clash choose the less costly product

USE CATALOG interview_prep;
USE SCHEMA practice;

-- create table products
-- (
-- product_id varchar(20) ,
-- cost int
-- );
-- insert into products values ('P1',200),('P2',300),('P3',500),('P4',800);

-- create table customer_budget
-- (
-- customer_id int,
-- budget int
-- );

-- insert into customer_budget values (100,400),(200,800),(300,1500);


WITH cte_1 AS
(
 SELECT 
    *,
    SUM(cost) OVER ( ORDER BY cost ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW ) AS r_cost FROM 
products

)

SELECT 
    cb.customer_id,
    cb.budget,
    COUNT(*) AS no_of_products,
    STRING_AGG(cte.product_id,",") WITHIN GROUP (ORDER BY cte.product_id) AS list_of_products
 FROM 
cte_1 AS cte
RIGHT JOIN customer_budget  AS cb ON r_cost <= budget
GROUP BY cb.customer_id, cb.budget;