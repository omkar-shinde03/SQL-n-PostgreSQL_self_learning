

-- joins are noting but the combinig  or attaching the two or more tables .

-- JOIN HAS AN UNIVERSAL RULE ....
--  ATLIST ONE COLUMS FROM BOTH THE TABLES SHOULD AHAVE A AISMSILAR DATATYPES.

-- THERE ARE FOR BASICS JOINS  AND ALSO SOME ADVANCED JOINS ..

-- BUT BASICALY THE 4 BASIC JOINS ARE 

1. INNER JOIN  -- only common data is extarcted 
2.LEFT JOIN  -- all the data from teh left table and matching data from the matching criteria
3.
4.



-- 1. INNER JOIN 

SELECT emp_no , birth_date,first_name ,gender_name
from 
employee_table as emp 
inner join  gender_table as gen 
on
gen.gender = emp.gender ; 

-- joining more then 2 tables 

select 
< - the columns that we want to fetch - >
from 
employee emp 
inner join 
managers mgr on emo.sid_employee = mgr.sid_employee 
inner join 
salary_history slh ON
emo.sid_employee = slh.sid_employee;

--  we can add as manay tables as we want further in the query in this way 

--  in the same way we can also combile maultiplaaae and diffrent types of joins in the  single query 
--  ex we want to join 3 atables with inner join and the  left join we can do in the same way .






--2. LEFT JOIN  



























-- joining in the same table ( performing join i  to the same table we call as a  self join )

-- SELF JOIN 

SELECT * from management.imployeemTree AStime stampa 1:15 : 10 s SQL

