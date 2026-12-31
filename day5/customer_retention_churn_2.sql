USE CATALOG interview_prep;
USE SCHEMA practice;

SELECT date_trunc('month',a.order_date), count(distinct a.cust_id)  FROM transactions a
LEFT JOIN transactions b
ON a.cust_id = b.cust_id AND (date_diff( month, date_trunc('month',a.order_date), date_trunc('month',b.order_date)) == 1)
 WHERE b.cust_id IS NULL
GROUP BY date_trunc('month',a.order_date)



