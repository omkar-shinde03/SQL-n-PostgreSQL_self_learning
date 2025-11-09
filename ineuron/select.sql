

-- simple select statement 
SELECT * FROM dexxa ;


-- where clause with select statement 
SELECT * from dexxa 
    where gender = 'MALE';


-- multiple clauses (logical operators)
SELECT * from dexxa 
    where gender = 'MALE' and 
    vacationHours > 40 ;


-- specifiac colums 
SELECT job_title,marital_status,gender from dexxa 
    where gender = 'MALE' and 
    vacationHours > 40 ;

-- with in a aspecific order
SELECT job_title,marital_status,gender from dexxa 
    where gender = 'MALE' and 
    vacationHours > 40 
    ORDER BY desc; 


-- adding again one more clause  for alos the femail employeees

SELECT job_title,marital_status,gender from dexxa 
    where (gender = 'M' or gender = "F" )and 
    vacationHours > 40 ; 


    -------######## ORDER OF PRECEDENCE IN SQL  #############-------------
INTERVAL
BINARY, COLLATE
!
- (unary minus), ~ (unary bit inversion)
^
*, /, DIV, %, MOD
-, +
<<, >>
&
|
= (comparison), <=>, >=, >, <=, <, <>, !=, IS, LIKE, REGEXP, IN, MEMBER OF
BETWEEN, CASE, WHEN, THEN, ELSE
NOT
AND, &&
XOR
OR, ||
= (assignment), :=



    -------######## ORDER OF EXECUTION IN SQL  #############-------------
8 Stages of SQL Order of Execution 
FROM/JOIN 
WHERE 
GROUP BY 
HAVING 
SELECT 
DISTINCT 
ORDER BY 
LIMIT/OFFSET



-- IN --
where gender in ('MALE','FEMAIL')


-- to chek if null -- 
where gender is null


-- by defining range  for getting specific values 
select job_title,marital_status,gender
from dexxa where vacationHours BETWEEN 40 and 50 ;
-- tha data will be from the range of 40-50.




-- when u dont know the full name of the data and u wnat to fetch the full row .
SELECT <- the colums i want -> from <-table name-> 
where first_name like '_erri'


-- to get the disticnt 
SELECT disticnt first_name from <-table - name ->;
--  here we will not get the duplicate names  , one name will be given inly once  due ti the disticnt keyword.


-- CASE in the SQL is like the SWITCH  in the python or tcabliyu . 
-- we ctart the case statement with case keyword and end it with the end keyword
.
