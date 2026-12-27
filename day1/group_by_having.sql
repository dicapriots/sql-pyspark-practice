CREATE CATALOG IF NOT EXISTS interview_prep;
USE CATALOG interview_prep;
CREATE SCHEMA IF NOT EXISTS practice;
USE SCHEMA practice;


create  or replace table exams (student_id int, subject varchar(20), marks int);
insert into exams values
 (1,'Chemistry',91),(1,'Physics',91)
,(2,'Chemistry',80),(2,'Physics',90)
,(3,'Chemistry',80)
,(4,'Chemistry',71),(4,'Physics',54);


-- GET THE STUDENTS WHO HAVE APPEARED IN BOTH THE EXAM (Chemistry amd Physics) AND HAVE SCORED SAME MARKS IN BOTH THE SUBJECTS

SELECT 
student_id
FROM  exams
WHERE subject IN ('Chemistry','Physics')
GROUP BY student_id 
HAVING COUNT(DISTINCT(subject))=2 AND COUNT(DISTINCT(marks))=1;
