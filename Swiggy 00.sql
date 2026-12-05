CREATE DATABASE SWIGGY ;

USE swiggy ;

SHOW TABLES ;

SELECT * FROM restaurants ;

--- 1. SELECT all columns from the restaurant table
SELECT * FROM restaurants ;

--- 2. Display the names and cities of the restaurant table
SELECT name, city FROM restaurants ;

--- 3. Find all restaurants that located in bangalore
SELECT * FROM restaurants 
WHERE city = "bangalore" ;

--- 4. List the names and ratings of restaurants with a rating greater than 4.0
SELECT * FROM restaurants 
WHERE rating > 4.0 ; 

--- 5. Find the restaurants where the cost is less than or equal to 300
SELECT * FROM restaurants
WHERE cost <= 300 ;

--- 6. Display all distinct cuisine types available, count in the dataset
SELECT DISTINCT cuisine FROM restaurants ;

--- 7. Find all restaurants serving Biriyani cuisine
SELECT * FROM restaurants
WHERE cuisine = "Biryani" ;

--- 8. Show the Top 5 restaurants with highest ratings
SELECT * FROM restaurants
ORDER BY rating DESC
LIMIT 5 ;

--- 9. List restaurants with rating greater than 1000
SELECT * FROM restaurants
WHERE rating_count> 1000 ;

--- 10. Count the total number of restaurants in the datasets
SELECT COUNT(*) AS num_of_rest
FROM restaurants ;

--- 11. Find the average cost of all restaurants 
SELECT AVG(COST) AS avg_cost 
FROM restaurants 
WHERE cost > 100 ;

--- 12. Display restaurants names and costs ordered by cost in ascending order
SELECT name, cost FROM restaurants
ORDER BY cost ASC;

--- 13. Find the average rating of restaurants for each city
SELECT AVG(rating), city FROM restaurants 
GROUP BY city ;

--- 14. Count the number of restaurants available in each city
SELECT city, COUNT(name) FROM restaurants 
GROUP BY city ;

--- 15. Find the maximum and minimum cost of restaurants for each cuisine.
SELECT cuisine, 
       MAX(cost) AS max_cost, 
       MIN(cost) AS min_cost
       FROM restaurants
GROUP BY cuisine ;

--- 16. List cuisines that have more than 10 restaurants.
SELECT cuisine, COUNT(*) FROM restaurants
GROUP BY cuisine
HAVING COUNT(*) > 10 ;

--- 17. Find the top 3 cities with the highest number of restaurants.
SELECT citY, COUNT(*) FROM restaurants
GROUP BY citY 
ORDER BY COUNT(*) DESC
LIMIT 3 ;


--- 18. Display the average cost of restaurants for each cuisine.
SELECT cuisine, AVG(cost) FROM restaurants
GROUP BY cuisine;

--- 19. Find cities where the average restaurant rating is greater than 4.0.
SELECT city, AVG(rating) from restaurants
GROUP BY city
HAVING AVG(rating) > 4.0 ;

--- 20. List restaurants whose cost is higher than the average cost of all restaurants.


USE swiggy ;

-- 1. Which restaurant of abohar is visited by least number of people?
SELECT * 
FROM restaurants
WHERE city = "Delhi"
AND rating_count = (SELECT MIN(rating_count) 
                    FROM restaurants
                    WHERE city = "Delhi" ) ;

-- 2. Which restaurant has generated maximum revenue all over india?
SELECT name, cost*rating_count AS revenue 
FROM restaurants
WHERE cost*rating_count = (SELECT MAX(cost*rating_count)
                           FROM restaurants) ;
                           
-- 3. How many restaurants are having rating more than the average rating?
SELECT Count(*)
FROM restaurants
WHERE rating > (SELECT AVG(rating)
                FROM restaurants ) ;
                
-- 4. Which restaurant of Delhi has generated most revenue?
SELECT name, cost*rating_count AS revenue, city
FROM restaurants
WHERE city = "Delhi"
AND cost*rating_count = (SELECT MAX(cost*rating_count)
                         FROM restaurants 
                         WHERE city = "Delhi") ;
                         
--- Using CTE (Common Table Expression)
WITH t1 AS (
SELECT name, cost*rating_count AS revenue, city
FROM restaurants
WHERE city = "Delhi")

SELECT name, revenue, city
FROM t1
WHERE city = "Delhi"
AND revenue = (SELECT MAX(revenue)
                         FROM t1
                         WHERE city = "Delhi") ;
                         
---- 5. Which restaurant chain has maximum number of restaurants?
SELECT name, COUNT(*) AS no_of_res
FROM restaurants
GROUP BY name
ORDER BY no_of_res DESC
LIMIT 1;
             
--- Using CTE
WITH t2 AS (
SELECT name, COUNT(*) AS no_of_res
FROM restaurants
GROUP BY name )

SELECT name
FROM t2
WHERE no_of_res = (SELECT MAX(no_of_res)
                 FROM t2 ) ;
                 
-- 6. Which restaurant chain has generated maximum revenue?
-- Using CTE
WITH t3 AS (
SELECT name, sum(cost*rating_count) AS revenue
FROM restaurants
GROUP BY name )
                 
SELECT name, revenue
FROM t3
WHERE revenue = (SELECT MAX(revenue)
                 FROM t3)                 
--- 7. Which city has maximum number of restaurants?
SELECT city, count(*) AS max_of_restaurants
FROM restaurants
GROUP BY city 
ORDER BY count(*) DESC
LIMIT 1 ;

--- Using CTE
WITH t4 AS (
SELECT city, count(*) AS num_of_res
FROM restaurants 
GROUP BY city )

SELECT city, num_of_res
FROM t4
WHERE num_of_res = (SELECT MAX(num_of_res)
                    FROM t4 ) ;

--- 1. SELECT all records from the restaurants table.
SELECT * FROM restaurants ;

--- 2. Rank every restaurant from most expensive to least expensive.
SELECT *, RANK()
OVER (ORDER BY cost ASC) AS ranking
FROM restaurants ;

--- 3. Rank every restaurant from most visited to least visited.
SELECT *, RANK()
OVER (ORDER BY rating_count DESC) AS ranking
FROM restaurants ;

--- 4. Rank every restaurant from most expensive to least expensive as per their city.
SELECT *, RANK()
OVER (Partition BY city ORDER BY cost DESC) AS ranking_city
FROM restaurants ;

--- 5. Dense-rank every restaurant from most expensive to least expensive as per their city.
SELECT *, DENSE_RANK()
OVER (Partition BY city ORDER BY cost DESC) AS ranking_city
FROM restaurants ;

--- 6. Row-number every restaurant from most expensive to least expensive as per their city.
SELECT *, ROW_NUMBER()
OVER (PARTITION BY city ORDER BY cost ) AS row_num
FROM restaurants ;

--- 7. Rank the restaurant based on their prices (most to least expensive) as per cuisine using rank, dense_rank, and row_number.
SELECT *, RANK()
OVER (PARTITION BY cuisine ORDER BY cost) AS ranking_res
FROM restaurants ;

SELECT *, DENSE_RANK()
OVER (PARTITION BY cuisine ORDER BY cost) AS ranking_res
FROM restaurants ;

SELECT *, ROW_NUMBER()
OVER (PARTITION BY cuisine ORDER BY cost) AS ranking_res
FROM restaurants ;






