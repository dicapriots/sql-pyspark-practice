/* write a query to find PersonID, Name, number of friends, sum of marks of person who have friends with total score greater than 100. */
USE CATALOG interview_prep;
USE SCHEMA practice;

-- Create table friend (pid int, fid int);

-- insert into friend (pid , fid ) values ('1','2');
-- insert into friend (pid , fid ) values ('1','3');
-- insert into friend (pid , fid ) values ('2','1');
-- insert into friend (pid , fid ) values ('2','3');
-- insert into friend (pid , fid ) values ('3','5');
-- insert into friend (pid , fid ) values ('4','2');
-- insert into friend (pid , fid ) values ('4','3');
-- insert into friend (pid , fid ) values ('4','5');


-- create table person (PersonID int,	Name varchar(50),	Score int);
-- insert into person(PersonID,Name ,Score) values('1','Alice','88');
-- insert into person(PersonID,Name ,Score) values('2','Bob','11');
-- insert into person(PersonID,Name ,Score) values('3','Devis','27');
-- insert into person(PersonID,Name ,Score) values('4','Tara','45');
-- insert into person(PersonID,Name ,Score) values('5','John','63');

-- select * from person;
-- select * from friend;

WITH cte_1 AS 
(
    SELECT
    f.pid,
    count(p.PersonID) as num_of_friends,
    sum(p.Score) as total_score
FROM friend AS f
    LEFT JOIN person AS p
    ON f.fid = p.PersonID
GROUP BY f.pid
HAVING sum(p.Score)>100
)

SELECT 
    c.pid,
    p.Name,
    c.num_of_friends,
    c.total_score
FROM person AS p
    INNER JOIN cte_1 AS c
    ON p.PersonID = c.pid

