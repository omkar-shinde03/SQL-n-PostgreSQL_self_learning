Creating Tables
A table is the core structure of a database where data is stored in rows and columns. While creating a table, you must define:

Column names
Data types (e.g., INT, VARCHAR, DATE)
Constraints (e.g., PRIMARY KEY, NOT NULL, UNIQUE, DEFAULT, FOREIGN KEY)
Syntax:

CREATE TABLE table_name (
    column1 datatype constraint,
    column2 datatype constraint,
    ...
);


or 


CREATE table table_name
(
Column1 datatype (size),
column2 datatype (size),
.
.
columnN datatype(size)
);


----------------------------------------------------------------------------------------------------------


Inserting Data into the Table
After creating the table, you can use INSERT INTO command to add data into it. Here is how to add some sample records into the Customer table:

INSERT INTO Customer (CustomerID, CustomerName, LastName, Country, Age, Phone)
VALUES (1, 'Shubham', 'Thakur', 'India','23','xxxxxxxxxx'),
       (2, 'Aman ', 'Chopra', 'Australia','21','xxxxxxxxxx'),
       (3, 'Naveen', 'Tulasi', 'Sri lanka','24','xxxxxxxxxx'),
       (4, 'Aditya', 'Arpan', 'Austria','21','xxxxxxxxxx'),
       (5, 'Nishant. Salchichas S.A.', 'Jain', 'Spain','22','xxxxxxxxxx');


----------------------------------------------------------------------------------------------------------


Create Table from Existing Table
We can also create a new table based on the structure (and optionally the data) of an existing table. The CREATE TABLE AS SELECT command allows us to duplicate an entire table or select specific columns to form a new one. The following query creates a new table called SubTable that contains CustomerID and CustomerName from the existing Customer table.

Syntax:

CREATE TABLE new_table_name AS
SELECT column1, column2, ...
FROM existing_table_name
WHERE ...;
In this example, we create a new table SubTable that contains just the CustomerID and CustomerName columns from the Customer table. This method is useful for creating backups or performing quick data migrations.

Query:

CREATE TABLE SubTable AS
SELECT CustomerID, CustomerName
FROM customer;
----------------------------------------------------------------------------------------------------------


Verifying Table Creation
After running the CREATE TABLE query, the system shows a success message like Table created successfully. To confirm that the table exists, we can list all tables in the current database using:

SHOW TABLES;


----------------------------------------------------------------------------------------------------------


Deleting a Table
If you no longer need a table, use:

DROP TABLE Student;

DROP TABLE IF EXISTS categories;


DROP TEMPORARY TABLE temp_table_name;


if the table is temporary table and in that case we have to use this command.


----------------------------------------------------------------------------------------------------------

SQL TRUNCATE TABLE
The TRUNCATE TABLE statement in SQL is used to quickly remove all rows from a table, effectively emptying the table.
Unlike the DELETE statement, which removes rows one at a time and can be rolled back (depending on the database support for transactions).
TRUNCATE TABLE is usually more efficient because it deallocates the data pages used by the table, rather than performing individual row deletions.
Note: The TRUNCATE command can not be used to Truncate a Column or Database in SQL.

Syntax

TRUNCATE TABLE Syntax is:

TRUNCATE TABLE table_name;



----------------------------------------------------------------------------------------------------------



Key Tips for Using CREATE TABLE in SQL
To ensure the smooth creation and management of your tables, keep these points in mind:

1. The CREATE TABLE statement can also define constraints like NOT NULL, UNIQUE, and DEFAULT.

2. If you attempt to create a table that already exists, SQL will throw an error. To avoid this, you can use the IF NOT EXISTS clause.

CREATE TABLE IF NOT EXISTS Customer (...);
3. Always define appropriate data types for each column (e.g., VARCHAR(50) for names and INT for IDs) to optimize performance and storage.

4. After creating a table, use the following command to view the structure of your table:

DESC table_name;
5. If you need to change the table’s structure after creation (e.g., renaming a column, adding a new column), use the ALTER TABLE statement.


----------------------------------------------------------------------------------------------------------


RENAMING THE TABLE 

What is ALTER Command in SQL?
The ALTER TABLE command in SQL allows us to modify the structure of an existing table. Whether we need to rename a table, rename a column, add a new column, or change the data type of a column, this command makes it easy to apply changes without affecting the data already stored. The ALTER command is fundamental for database management and is often used by developers to keep schemas aligned with evolving application needs.

Here are some common tasks you can achieve using the ALTER command:

Renaming a table.
Changing a column name.
Adding or deleting columns.
Modifying the data type of a column.
Syntax for ALTER Command

1. Renaming a Table
ALTER TABLE table_name
RENAME TO new_table_name;

ex: ALTER TABLE Student RENAME TO Student_Details;
----------------------------------------------------------------------------------------------------------

2. Renaming a Column
ALTER TABLE table_name
RENAME COLUMN old_column_name TO new_column_name;

ex:  ALTER TABLE Student RENAME Column name TO FIRST_NAME;
----------------------------------------------------------------------------------------------------------

3. Adding a New Column
ALTER TABLE table_name
ADD column_name datatype;

ex:ALTER TABLE Student ADD marks INT;


4. Modifying a Column Data Type
ALTER TABLE table_name
MODIFY COLUMN column_name new_datatype;

ex: ALTER TABLE Student_Details
MODIFY COLUMN phone BIGINT;


----------------------------------------------------------------------------------------------------------
----------------------------------------------------------------------------------------------------------

Additional ALTER Command Use Cases
1. Removing a Column: In some cases, we might need to remove a column. To do that, you can use the DROP COLUMN syntax:

ALTER TABLE Student_Details

DROP COLUMN marks;

This command deletes the marks column entirely from the table


----------------------------------------------------------------------------------------------------------


2. Changing a Column's Default Value: We can also modify a column's default value using the SET DEFAULT clause:

ALTER TABLE Student_Details

ALTER COLUMN age SET DEFAULT 18;

----------------------------------------------------------------------------------------------------------

3. Renaming a Table or Column in Different Databases: Note that SQL syntax can vary across different database systems. Here’s how we would rename a table or column in MySQL, MariaDB, and Oracle:

MySQL / MariaDB: The syntax for renaming a column is similar, but you must also use the CHANGE COLUMN command to rename a column:
ALTER TABLE Student

CHANGE COLUMN old_column_name new_column_name datatype;

Oracle: Oracle supports the RENAME COLUMN syntax but requires different syntax for renaming a table:
ALTER TABLE Student RENAME COLUMN old_column_name TO new_column_name;




Methods for Cloning Tables in SQL
There are three different methods to create a clone table in SQL:

Simple Cloning
Deep Cloning
Shallow Cloning

----------------------------------------------------------------------------------------------------------
----------------------------------------------------------------------------------------------------------

1. Simple Cloning
In this method, the clone table creates a copy of the original table’s structure and data, but constraints like primary keys, unique keys, and auto-increment properties are not preserved.

Syntax

CREATE TABLE clone_table SELECT * FROM original_table;

Example:
Let us see the example to understand how simple cloning syntax works

CREATE TABLE STUDENT_COPY AS SELECT * FROM STUDENT;
SELECT * FROM STUDENT_COPY;

----------------------------------------------------------------------------------------------------------

2. Shallow Cloning
Shallow cloning is the method in which the clone table gets the same structure as the original table but it does not inherits or copy the data from the original table. In other words, we will have the empty table including indices such as primary key, unique key, and auto_increment. It also preserves constraints like primary keys and unique keys.

Syntax

CREATE TABLE clone_table  LIKE original_table;

Example:

CREATE TABLE STUDENT_SHALLOW_CLONE LIKE STUDENT;
SELECT * FROM STUDENT_SHALLOW_CLONE;


----------------------------------------------------------------------------------------------------------


3. Deep Cloning
This method is widely used for creating the clone tables in SQL as it inherits all the properties of original table including indices such as primary key, unique, and auto_increment as well as inherits the existing data from the original table.

Syntax

CREATE TABLE clone_table LIKE original_table;
INSERT INTO clone_table SELECT * FROM original_table;

Example:

CREATE TABLE STUDENT_DEEP_CLONE LIKE STUDENT;
INSERT INTO STUDENT_DEEP_CLONE SELECT * FROM STUDENT;
SELECT * FROM STUDENT_DEEP_CLONE;





What Are Temporary Tables in SQL?

A temporary table in SQL is a special type of table that is created and stored in the systems temporary database (such as TempDB in SQL Server). This table is primarily used to store and generate important mediation results when executing a query, stored procedure, or session.

Temporary tables are automatically deleted when the session or transaction that created them ends, making them perfect for temporary or intermediate data storage. They are particularly useful in situations where you need to perform calculations or data transformations without changing the permanent database structure.

Syntax:

To Create a Temporary Table:
CREATE TABLE #EmpDetails (id INT, name VARCHAR(25))  

To Insert Values Into Temporary Table:
INSERT INTO #EmpDetails VALUES (01, 'Lalit'), (02, 'Atharva') 

To Select Values from the Temporary Table:
SELECT * FROM #EmpDetails 



Types of Temporary Tables in SQL
There are 2 types of Temporary Tables: Local Temporary Table, and Global Temporary Table. These are explained as following below.

Local Temporary Table
A Local Temp Table is available only for the session that has created it. It is automatically dropped (deleted) when the connection that has created it, is closed. To create Local Temporary Table Single "#" is used as the prefix of a table name. Also, the user can drop this temporary table by using the "DROP TABLE #EmpDetails" query. There will be Random Numbers are appended to the Name of Table Name. If the Temporary Table is created inside the stored procedure, it get dropped automatically upon the completion of stored procedure execution.

Example:

CREATE PROCEDURE ProcTemp 
AS
BEGIN
CREATE TABLE #EmpDetails
INSERT INTO #EmpDetails VALUES ( 01, 'Lalit'), ( 02, 'Atharva')
SELECT * FROM #EmpDetails
END
EXECUTE ProcTemp 
Global Temporary Table: To create a Global Temporary Table, add the "##" symbol before the table name.

Example:
CREATE TABLE ##EmpDetails (id INT, name VARCHAR(25)) 

Global Temporary Tables are visible to all connections and Dropped when the last connection referencing the table is closed. Global Table Name must have an Unique Table Name. There will be no random Numbers suffixed at the end of the Table Name.

Differences Between Local and Global Temporary Tables

Feature	    Local Temporary Table               :          	Global Temporary Table
Prefix	    # (Single hash)                     :         	## (Double hash)
Scope	    Only the session that created it    :                     	Available to all sessions
Lifetime	    Automatically dropped when the session ends	     :       Dropped when the last connection referencing the table ends
Accessibility   	Only the creating session can access it       :          	All sessions can access it
Usage	    Session-specific data storage                         :	Shared temporary data storage for multiple sessions





SQL ALTER TABLE statement modify the structure of an existing table in a database. Whether adding new columns, modifying existing ones, deleting columns or renaming them. ALTER TABLE statement enables you to make changes without losing data stored in the table.

Syntax:
ALTER TABLE table_name [ADD | DROP | MODIFY] column_name datatype;

Parameters:

table_name: name of the table you want to modify.
ex:
ALTER TABLE Customer
RENAME TO Clients;



ex:
ALTER TABLE Customer
RENAME COLUMN CustomerName TO FirstName;


ADD: used to add a new column.
ex:
ALTER TABLE Students
ADD Email varchar(255);
ex:
ALTER TABLE Student ADD 
(AGE number (3), COURSE VARCHAR (40));


DROP: used to remove an existing column.
ex:
ALTER TABLE Students
DROP COLUMN Grade;


MODIFY: used to change datatype or definition of an existing column.
ex:
ALTER TABLE Students
MODIFY COLUMN Address VARCHAR(100);