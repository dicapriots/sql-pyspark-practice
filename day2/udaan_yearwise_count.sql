--business_city table has data from the day udaan has started operation 
--write a SQL to identify yearwise count of new cities where udaan started their operations

USE CATALOG interview_prep;
USE SCHEMA practice;

-- create table business_city (
-- business_date date,
-- city_id int
-- );

-- insert into business_city
-- values(cast('2020-01-02' as date),3),(cast('2020-07-01' as date),7),(cast('2021-01-01' as date),3),(cast('2021-02-03' as date),19)
-- ,(cast('2022-12-01' as date),3),(cast('2022-12-15' as date),3),(cast('2022-02-28' as date),12);


-- SELECT 
--     year,
--     COUNT(year) AS new_cities
-- FROM
-- (
-- SELECT 
--     city_id,
--     YEAR(MIN(business_date)) AS year
-- FROM
-- business_city
-- GROUP BY city_id
-- )t
-- GROUP BY year
-- ORDER BY year;

WITH cte AS
(
SELECT 
     YEAR(business_date) AS year,
     city_id
FROM business_city
)

SELECT
      a.year,
      COUNT (DISTINCT CASE WHEN b.year IS NULL THEN  a.city_id  END) AS new_cities
FROM cte a
LEFT JOIN cte b
ON a.year > b.year AND a.city_id = b.city_id
GROUP BY a.year;


