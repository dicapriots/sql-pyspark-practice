USE CATALOG interview_prep;
USE SCHEMA practice;

-- create table bms (seat_no int ,is_empty varchar(10));
-- insert into bms values
-- (1,'N')
-- ,(2,'Y')
-- ,(3,'N')
-- ,(4,'Y')
-- ,(5,'Y')
-- ,(6,'Y')
-- ,(7,'N')
-- ,(8,'Y')
-- ,(9,'Y')
-- ,(10,'Y')
-- ,(11,'Y')
-- ,(12,'N')
-- ,(13,'Y')
-- ,(14,'Y');


-- METHOD 1
-- WITH cte_1 AS(
-- SELECT 
--     seat_no,
--     is_empty,
--     LAG(is_empty,1) OVER(ORDER BY seat_no) AS prev_1,
--     LAG(is_empty,2) OVER(ORDER BY seat_no) AS prev_2,
--     LEAD(is_empty,1) OVER(ORDER BY seat_no) AS next_1,
--     LEAD(is_empty,2) OVER(ORDER BY seat_no) AS next_2
--  FROM bms)

--  SELECT seat_no
--  FROM cte_1
--  WHERE (is_empty = 'Y' AND prev_1 = 'Y' AND next_1 = 'Y') OR
--         (is_empty = 'Y' AND prev_1 = 'Y' AND prev_2 = 'Y') OR
--         (is_empty = 'Y' AND next_1 = 'Y' AND next_2 = 'Y');


--  METHOD 2

-- SELECT seat_no FROM
-- (SELECT 
--     seat_no,
--     is_empty,
--     SUM (CASE WHEN is_empty = 'Y'  THEN 1 ELSE 0 END ) OVER(ORDER BY seat_no ROWS BETWEEN 2 PRECEDING AND CURRENT ROW ) AS s_1,
--     SUM (CASE WHEN is_empty = 'Y'  THEN 1 ELSE 0 END ) OVER(ORDER BY seat_no ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING ) AS s_2,
--     SUM (CASE WHEN is_empty = 'Y'  THEN 1 ELSE 0 END ) OVER(ORDER BY seat_no ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING) AS s_3
-- FROM bms)
-- WHERE s_1 = 3 OR s_2 = 3 OR s_3 = 3;


-- METHOD 3
WITH cte AS (
(SELECT*,
seat_no - rn AS diff FROM
(SELECT 
    seat_no,
    is_empty,
    ROW_NUMBER() OVER(ORDER BY seat_no) AS rn
FROM bms
WHERE is_empty = 'Y'
))
)
SELECT seat_no FROM cte
WHERE diff IN
(
SELECT diff FROM cte
GROUP BY diff
HAVING COUNT(*)>=3
)











