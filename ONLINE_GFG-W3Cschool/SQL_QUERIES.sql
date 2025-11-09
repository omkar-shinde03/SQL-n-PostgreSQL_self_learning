
-----SELECT------
SQL SELECT is used to retrieve data from one or more tables, either all records or specific results based on conditions. It returns output in a tabular format of rows and columns.

Extracts data from tables.
Targets specific or all columns (*).
Supports filtering, sorting, grouping, and joins.
Results are stored in a result set.

Syntax:
SELECT column1,column2.... FROM table_name;

ex: 
SELECT * FROM cars;




-----INSERT----
SQL INSERT INTO Statement
INSERT INTO statement is used to add new rows to an existing table. It can insert values into all columns, specific columns, or even copy data from another table. This command is essential for populating databases with meaningful records such as customers, employees or students.

------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------

1.INTO ALL COLUMNS :

INSERT INTO table_name 
VALUES (value1, value2, value3, ...); 

------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------

2.INTO SPECIFIC COLUMNS:

INSERT INTO table_name (column1, column2, column4, ...)
VALUES (value1, value2, value4, ...); 

------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------

3.MULTIPLE ROWS AT ONCE:

INSERT INTO Student (ROLL_NO, NAME, ADDRESS, PHONE, AGE) 
VALUES
(7, 'Mateo Garcia', 'Madrid', 'xxxxxxxxxx', 15),
(8, 'Hana Suzuki', 'Osaka', 'xxxxxxxxxx', 18),
(9, 'Oliver Jensen', 'Copenhagen', 'xxxxxxxxxx', 17),
(10, 'Amelia Brown', 'London', 'xxxxxxxxxx', 17);





Inserting Data from One Table into Another Table
We can also copy data from one table into another table using the INSERT INTO SELECT statement. This is very useful when we want to move or replicate data from one table to another without manually typing all the data.

------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------

Method 1: Insert All Columns from Another Table
Inserts every column from source table into destination table

INSERT INTO target_table
SELECT * FROM source_table;

------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------

Method 2: Insert Specific Columns from Another Table
Allows inserting only selected columns from the source table.

INSERT INTO target_table (col1, col2, ...)
SELECT col1, col2, ...
FROM source_table;

------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------

Method 3: Insert Specific Rows Based on Condition
You can also insert specific rows based on a condition by using the WHERE clause with the SELECT statement.

INSERT INTO target_table
SELECT * FROM source_table
WHERE condition;

------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------


Inserting Data Using Transactions
When inserting large amounts of data, you can use SQL transactions to ensure that all rows are inserted correctly. A transaction groups multiple SQL operations into a single unit, so if one operation fails, the entire transaction is rolled back.





-----UPDATE----

Syntax:

UPDATE table_name 
SET column1 = value1, column2 = value2,... 
WHERE condition;

ex:
UPDATE Customer 
SET CustomerName  = 'Nitin' 
WHERE Age = 22;


UPDATE Customer 
SET CustomerName = 'Satyam', 
Country = 'USA' 
WHERE CustomerID = 1;



---------DELETE--------

Syntax: 
DELETE FROM table_name
WHERE some_condition;

DELETE from customer
WHERE name = 'OMKAR';



------------------------------------------------------------------
Example 3: Delete All Records from a Table
If we need to delete all records from the table, we can omit the WHERE clause, or alternatively use the DELETE statement with an asterisk (*) to denote all rows.

Query:

DELETE FROM GFG_Employees;
Or
DELETE * FROM GFG_Employees; 

-----------------------------------------------------------------------------
----------ROLEBACK----------------

