/*The Pareto principle states that for many outcomes, roughly 80% of consequences come from 20% of causes. eg: 1- 80% of the productivity come from 20% of the employees.
2- 80 % of your sales come from 20 % of your clients.
3- 80% of decisions in a meeting are made in 20 % of the time
4- 80% of your sales comes from 20 % of your products or services.
*/

USE CATALOG interview_prep;
USE SCHEMA practice;

WITH cte AS (
SELECT Product_ID, 
SUM(Sales) AS sales
FROM orders
GROUP BY Product_ID
)
, cte_2 AS (
SELECT Product_ID,sales,
    SUM(sales) OVER (ORDER BY sales DESC ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total,
    SUM(sales) OVER () AS total
    FROM cte

)

SELECT * from cte_2
where running_total <= 0.80 * total
ORDER BY running_total;
