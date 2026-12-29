/*Prime subscription rate by product action Given the following two tables, return the fraction of users, rounded to two decimal places, who accessed Amzon music and upgraded to prime mebership within the first 30 days of signing up. */

USE CATALOG interview_prep;
USE SCHEMA practice;

-- create or replace table users_table
-- (
-- user_id integer,
-- name varchar(20),
-- join_date date
-- );


-- INSERT INTO users_table VALUES 
-- (1, 'Jon', TO_DATE('2-14-20', 'M-d-yy')), 
-- (2, 'Jane', TO_DATE('2-14-20', 'M-d-yy')), 
-- (3, 'Jill', TO_DATE('2-15-20', 'M-d-yy')), 
-- (4, 'Josh', TO_DATE('2-15-20', 'M-d-yy')), 
-- (5, 'Jean', TO_DATE('2-16-20', 'M-d-yy')), 
-- (6, 'Justin', TO_DATE('2-17-20', 'M-d-yy')), 
-- (7, 'Jeremy', TO_DATE('2-18-20', 'M-d-yy'));

-- create table events
-- (
-- user_id integer,
-- type varchar(10),
-- access_date date
-- );

-- INSERT INTO events VALUES
-- (1, 'Pay', TO_DATE('3-1-20', 'M-d-yy')), 
-- (2, 'Music', TO_DATE('3-2-20', 'M-d-yy')), 
-- (2, 'P', TO_DATE('3-12-20', 'M-d-yy')), 
-- (3, 'Music', TO_DATE('3-15-20', 'M-d-yy')), 
-- (4, 'Music', TO_DATE('3-15-20', 'M-d-yy')), 
-- (1, 'P', TO_DATE('3-16-20', 'M-d-yy')), 
-- (3, 'P', TO_DATE('3-22-20', 'M-d-yy'));

WITH prime_users AS(
SELECT 
    user_id
FROM events
WHERE type IN ('Music', 'P')
GROUP BY user_id
HAVING COUNT(DISTINCT type ) = 2
)
,cte AS
(
    SELECT DISTINCT
        p.user_id,
        u.name,
        e.type,
        u.join_date,
        e.access_date
    FROM prime_users p
    LEFT JOIN events e
    ON p.user_id = e.user_id
    LEFT JOIN users_table u
    ON p.user_id = u.user_id
    WHERE  type IN ('P') AND DATEDIFF(e.access_date, u.join_date) <= 30

)

SELECT ROUND(
(SELECT COUNT(*) from cte)
/(SELECT COUNT(DISTINCT user_id) FROM events WHERE type = 'Music')
,2) AS upgade_rate;