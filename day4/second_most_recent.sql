--Get the Second Most Recent Activity, if there is only one activity

USE CATALOG interview_prep;
USE SCHEMA practice;

-- create table UserActivity
-- (
-- username      varchar(20) ,
-- activity      varchar(20),
-- startDate     Date   ,
-- endDate      Date
-- );

-- insert into UserActivity values 
-- ('Alice','Travel','2020-02-12','2020-02-20')
-- ,('Alice','Dancing','2020-02-21','2020-02-23')
-- ,('Alice','Travel','2020-02-24','2020-02-28')
-- ,('Bob','Travel','2020-02-11','2020-02-18');




WITH cte AS (
SELECT 
    username,
    activity,
    endDate,
    count(*) over(partition by username) as c_rnk,
    rank() over(partition by username order by endDate desc) as rnk
FROM UserActivity
)


SELECT 
    username,
    activity,
    endDate
FROM cte
WHERE c_rnk = 1
OR rnk = 2









