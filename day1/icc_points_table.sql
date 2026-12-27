USE CATALOG interview_prep;
USE SCHEMA practice;

-- create table icc_world_cup
-- (
-- Team_1 Varchar(20),
-- Team_2 Varchar(20),
-- Winner Varchar(20)
-- );
-- INSERT INTO icc_world_cup values('India','SL','India');
-- INSERT INTO icc_world_cup values('SL','Aus','Aus');
-- INSERT INTO icc_world_cup values('SA','Eng','Eng');
-- INSERT INTO icc_world_cup values('Eng','NZ','NZ');
-- INSERT INTO icc_world_cup values('Aus','India','India');

-- select * from icc_world_cup;

with cte_1 as
(
SELECT Team_1,
       CASE WHEN Team_1 = Winner 
            THEN 1
            ELSE 0
        END AS Wins
FROM icc_world_cup
UNION ALL
SELECT Team_2,
       CASE WHEN Team_2 = Winner 
            THEN 1
            ELSE 0
        END AS Wins
FROM icc_world_cup
)

SELECT 
Team_1,
COUNT(Team_1) AS Matches_played,
SUM(Wins) AS no_of_wins,
COUNT(Team_1) - SUM(Wins) AS no_of_losses
FROM cte_1
GROUP BY Team_1;