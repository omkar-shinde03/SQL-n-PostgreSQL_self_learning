--Query the Name of any student in STUDENTS who scored higher than  Marks. Order your output by the last three characters of each name. If two or more students both have names ending in the same last three characters (i.e.: Bobby, Robby, etc.), secondary sort them by ascending ID.--

SELECT Name
FROM STUDENTS
WHERE Marks > 75
ORDER BY RIGHT(Name, 3), ID ASC;    -- multiple order by parameters -- 





--Write a query that prints a list of employee names (i.e.: the name attribute) for employees in Employee having a salary greater than 2000 per month who have been employees for less than 10 months. Sort your result by ascending employee_id.--

select name from (select * from employee where salary > 2000) where months <10 ; --easy and applied -- 





--  Query the list of CITY names from STATION which have vowels (i.e., a, e, i, o, and u) as both their first and last characters. Your result cannot contain duplicates.

SELECT distinct city from station where left(city,1) IN ('a','e','i','o','u') AND Right(city,1) IN ('a','e','i','o','u');






-- Query the list of CITY names starting with vowels (i.e., a, e, i, o, or u) from STATION. Your result cannot contain duplicates.

SELECT DISTINCT city
FROM station
WHERE city LIKE 'a%' 
   OR city LIKE 'e%' 
   OR city LIKE 'i%' 
   OR city LIKE 'o%' 
   OR city LIKE 'u%';


-- or:

 SELECT DISTINCT city
FROM station
WHERE LEFT(city, 1) IN ('a','e','i','o','u');







-- Query the list of CITY names from STATION that either do not start with vowels or do not end with vowels. Your result cannot contain duplicates.
-- BE CAREFULL WITH THESE KIND OF TRICK SHITS 

SELECT distinct city from station where left(city,1) NOT IN ('a','e','i','o','u') OR Right(city,1) NOT IN ('a','e','i','o','u');






-- SELECT distinct city from station where left(city,1) NOT IN ('a','e','i','o','u') OR Right(city,1) NOT IN ('a','e','i','o','u');

SELECT sum(population) from city where DISTRICT = 'California';





--Query the difference between the maximum and minimum populations in CITY.

SELECT (max(population) - min(population)) as DIFFRENCE from city;










-- ##### FUKING HARDEST PROBLEM FOR FIRST TIME
--  here we have to collabe two queries to get the ouct put and the both the cqueries are the  fucking sickk and you will remember this problem for restb of yiur life ..

SELECT CONCAT(Name, '(', LEFT(Occupation, 1), ')')
FROM OCCUPATIONS
ORDER BY Name;
SELECT CONCAT('There are a total of ', COUNT(*), ' ', LOWER(Occupation), 's.')
FROM OCCUPATIONS
GROUP BY Occupation
ORDER BY COUNT(*), Occupation;










-- even this aporblem touhht me a lot and it was so chnalengeing i tried and i did great . not got at first hit but ill write this kind of queries like a butter in just few days .
select concat(max(months*salary), ' ',COUNT(*))
from employee
where (months*salary) = (
    select max(months*salary)from employee
);




-- firsty time i have seen this kind od SQL query and i learned a new thing today ..
-- its a logic in SQL its still a basic if else statement but it was new for me..


SELECT CASE WHEN A + B <= C 
OR A + C <= B 
OR B + C <= A THEN 'Not A Triangle'
WHEN A = B AND B = C THEN 'Equilateral'
WHEN A = B OR B = C OR A = C THEN 'Isosceles'
ELSE 'Scalene' END AS TRIANGLE_TYPE FROM TRIANGLES;

--  take a look.  no one ever asked this kind of query to me in any of my interviews.






-- this is again the new way to write query that i learned today ,, and its the Round key word that i hasd forgoten which roundents the dedcimal value as we want to do ..

SELECT ROUND(SUM(LAT_N),2),
ROUND(SUM(LONG_W),2) FROM STATION;






-- Query the Western Longitude (LONG_W) for the largest Northern Latitude (LAT_N) in STATION that is less than . Round your answer to decimal places. Input Format The STATION table is described as follows: Station.jpg where LAT_N is the northern latitude and LONG_W is the western longitude.

------ the problem of simple sub query that i stugules with  --- 

SELECT ROUND(LONG_W,4)
from STATION
where LAT_N = (
    SELECT max(LAT_N)
    from station 
    where LAT_N < 137.2345
);




-- Consider p1(a,b) and p2(c,d) to be two points on a 2D plane. happens to equal the minimum value in Northern Latitude (LAT_N in STATION). happens to equal the minimum value in Western Longitude (LONG_W in STATION). happens to equal the maximum value in Northern Latitude (LAT_N in STATION). happens to equal the maximum value in Western Longitude (LONG_W in STATION). Query the Manhattan Distance between points and and round it to a scale of decimal places. Input Format The STATION table is described as follows: Station.jpg where LAT_N is the northern latitude and LONG_W is the western longitude.


select round(
    ABS(max(LAT_N) - min(LAT_N)
    + ABS(max(LONG_W) - min(LONG_W)
    )),4) as distance
    from station ;  
--  here the ABS is for absalute value for as absalute  calculation of the disctance
