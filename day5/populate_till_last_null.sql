--write a sql to populate category values to the last not null value

USE CATALOG interview_prep;
USE SCHEMA practice;


-- create table brands 
-- (
-- category varchar(20),
-- brand_name varchar(20)
-- );
-- insert into brands values
-- ('chocolates','5-star')
-- ,(null,'dairy milk')
-- ,(null,'perk')
-- ,(null,'eclair')
-- ,('Biscuits','britannia')
-- ,(null,'good day')
-- ,(null,'boost');



WITH first AS (

    SELECT 
        brand_name,
        category,
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS rn
    FROM brands
   
)
, second AS(
SELECT *,
LEAD(rn,1,99999) OVER ( ORDER BY rn) AS srn
FROM first
 WHERE category IS NOT NULL
)



SELECT 
 f.brand_name,
 s.category,
 f.rn
FROM first f
INNER JOIN second s 
ON f.rn >= s.rn AND f.rn < s.srn 
ORDER BY f.rn
 








