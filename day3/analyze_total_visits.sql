USE CATALOG interview_prep;
USE SCHEMA practice;

-- create table entries ( 
-- name varchar(20),
-- address varchar(20),
-- email varchar(20),
-- floor int,
-- resources varchar(10));

-- insert into entries 
-- values ('A','Bangalore','A@gmail.com',1,'CPU'),('A','Bangalore','A1@gmail.com',1,'CPU'),('A','Bangalore','A2@gmail.com',2,'DESKTOP')
-- ,('B','Bangalore','B@gmail.com',2,'DESKTOP'),('B','Bangalore','B1@gmail.com',2,'DESKTOP'),('B','Bangalore','B2@gmail.com',1,'MONITOR');

WITH total_visits AS(
    SELECT name,
    COUNT(*) AS total_visits
    FROM entries
    GROUP BY name
)
,
most_visited AS(
SELECT
    name,
    floor,
    RANK() OVER(PARTITION BY name ORDER BY COUNT(*) DESC) AS rn
    FROM entries
    GROUP BY name, floor
)
,
resources AS(
    SELECT
    name,
    CONCAT_WS(",",COLLECT_SET(resources)) AS resources
    FROM entries
    GROUP BY name
)
,
cte AS(
    SELECT
    tv.name,
    tv.total_visits,
    mv.floor
    FROM total_visits tv
    JOIN most_visited mv
    ON tv.name = mv.name
    WHERE mv.rn = 1
)



SELECT 
    c.name,
    c.total_visits,
    c.floor AS most_visited_floor,
    r.resources
 FROM resources AS r
  JOIN cte c 
  ON r.name = c.name
ORDER BY c.name
