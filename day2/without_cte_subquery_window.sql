USE CATALOG interview_prep;
USE SCHEMA practice;

/* Find the largest order by value for each salesperson and display order details Get the result without using sub query, cte, window functions, temp tables*/

-- CREATE OR REPLACE TABLE int_orders (
--   order_number   INT    NOT NULL,
--   order_date     DATE   NOT NULL,
--   cust_id        INT    NOT NULL,
--   salesperson_id INT    NOT NULL,
--   amount         DOUBLE NOT NULL
-- );

-- INSERT INTO int_orders VALUES
--   (30, DATE'1995-07-14', 9, 1, 460),
--   (10, DATE'1996-08-02', 4, 2, 540),
--   (40, DATE'1998-01-29', 7, 2, 2400),
--   (50, DATE'1998-02-03', 6, 7, 600),
--   (60, DATE'1998-03-02', 6, 7, 720),
--   (70, DATE'1998-05-06', 9, 7, 150),
--   (20, DATE'1999-01-30', 4, 8, 1800);

SELECT 
    a.salesperson_id,
         a.cust_id,
         a.amount,
    a.order_number,
    a.order_date
FROM int_orders a
JOIN int_orders b ON a.salesperson_id = b.salesperson_id
GROUP BY a.salesperson_id,
         a.cust_id,
          a.amount,
         a.order_number,
         a.order_date
HAVING a.amount >= MAX(b.amount);