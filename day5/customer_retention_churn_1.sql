--customer retention and customer churn metrics
--customer retention
/*Customer retention refers to a company's ability to turn customers into repeat buyers and prevent them from switching to a competitor.
It indicates whether your product and the quality of your service please your existing customers reward programs (cc companies)
wallet cash back (paytm/gpay)
zomato pro swiggy super
retention period */
-- USE CATALOG interview_prep;
-- USE SCHEMA practice;
-- create table transactions(
-- order_id int,
-- cust_id int,
-- order_date date,
-- amount int
-- );

-- insert into transactions values 
-- (1,1,'2020-01-15',150)
-- ,(2,1,'2020-02-10',150)
-- ,(3,2,'2020-01-16',150)
-- ,(4,2,'2020-02-25',150)
-- ,(5,3,'2020-01-10',150)
-- ,(6,3,'2020-02-20',150)
-- ,(7,4,'2020-01-20',150)
-- ,(8,5,'2020-02-20',150)
-- ;





USE CATALOG interview_prep;
USE SCHEMA practice;

SELECT MONTH(a.order_date),COUNT( DISTINCT b.cust_id) FROM transactions a
LEFT JOIN  transactions b
ON a.cust_id=b.cust_id
AND DATEDIFF(MONTH,b.order_date,a.order_date)=1
GROUP BY MONTH(a.order_date);








