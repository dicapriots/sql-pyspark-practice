--write a SQL to list emp name along with thier manager and and senior manager name --senior manager is manager's manager

USE CATALOG interview_prep;
USE SCHEMA practice;

-- create table emp(
-- emp_id int,
-- emp_name varchar(20),
-- department_id int,
-- salary int,
-- manager_id int,
-- emp_age int);

-- insert into emp
-- values
-- (1, 'Ankit', 100,10000, 4, 39);
-- insert into emp
-- values (2, 'Mohit', 100, 15000, 5, 48);
-- insert into emp
-- values (3, 'Vikas', 100, 12000,4,37);
-- insert into emp
-- values (4, 'Rohit', 100, 14000, 2, 16);
-- insert into emp
-- values (5, 'Mudit', 200, 20000, 6,55);
-- insert into emp
-- values (6, 'Agam', 200, 12000,2, 14);
-- insert into emp
-- values (7, 'Sanjay', 200, 9000, 2,13);
-- insert into emp
-- values (8, 'Ashish', 200,5000,2,12);
-- insert into emp
-- values (9, 'Mukesh',300,6000,6,51);
-- insert into emp
-- values (10, 'Rakesh',500,7000,6,50);

SELECT 
    a.emp_id,
    a.emp_name,
    a.salary AS emp_salary,
    b.emp_name AS manager,
    b.salary AS manager_salary,
    c.emp_name AS senior_manager,
    c.salary AS senior_manager_salary
FROM emp AS a
LEFT JOIN emp AS b ON a.manager_id = b.emp_id
LEFT JOIN emp AS c ON b.manager_id = c.emp_id
ORDER BY a.emp_id;