--  need to derive rank and dense rank output without using SQL window functions.

USE CATALOG interview_prep;
USE SCHEMA practice;

-- CREATE TABLE tbl (
--   id int,
--   salary int
-- );

-- -- insert
-- INSERT INTO tbl VALUES (1,100),(2,200),(3,200),(4,400),(5,500),(6,500),(7,600);


SELECT 
a.id,
a.salary,
(COUNT(b.salary) + 1) AS rnk ,
(COUNT(DISTINCT b.salary)+1) AS drnk
FROM tbl a
LEFT JOIN tbl b
ON  a.salary > b.salary
GROUP BY a.id,a.salary
ORDER BY a.salary;





