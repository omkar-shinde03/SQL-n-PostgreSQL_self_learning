
sql execution order:


FROM -> WHERE -> GROUP BY -> HAVING -> SELECT -> DISTINCT -> ORDER BY -> LIMIT .


SQL Query mainly works in three phases .

1) Row filtering - Phase 1: Row filtering - phase 1 are done by FROM, WHERE , GROUP BY , HAVING clause.

2) Column filtering: Columns are filtered by SELECT clause.

3) Row filtering - Phase 2: Row filtering - phase 2 are done by DISTINCT , ORDER BY , LIMIT clause.


------------------------------------------------------------------------------------------------------------------------------------------------------------

SQL Statements

Most of the actions you need to perform on a database are done with SQL statements.

SQL statements consist of keywords that are easy to understand.



SQL utilizes a set of reserved keywords and commands to interact with and manage relational databases. These keywords are fundamental to constructing SQL statements.

Here is a list of common SQL keywords, categorized by their primary function:

Data Query Language (DQL):
SELECT: Retrieves data from a database.
FROM: Specifies the table(s) to retrieve data from.
WHERE: Filters records based on a specified condition.
GROUP BY: Groups rows that have the same values in specified columns into a summary row.
HAVING: Filters groups based on a specified condition, typically used with GROUP BY.
ORDER BY: Sorts the result set.
DISTINCT: Returns only unique values.

Data Manipulation Language (DML):
INSERT INTO: Inserts new records into a table.
VALUES: Specifies the values to be inserted.
UPDATE: Modifies existing records in a table.
SET: Specifies the columns and their new values in an UPDATE statement.
DELETE FROM: Deletes records from a table.

Data Definition Language (DDL):
CREATE DATABASE: Creates a new database.
ALTER DATABASE: Modifies an existing database.
CREATE TABLE: Creates a new table.
ALTER TABLE: Modifies an existing table.
DROP TABLE: Deletes a table.
CREATE INDEX: Creates an index.
DROP INDEX: Deletes an index.

Data Control Language (DCL):
GRANT: Gives user privileges on database objects.
REVOKE: Removes user privileges on database objects.


Transaction Control Language (TCL):
COMMIT: Saves changes made during a transaction.
ROLLBACK: Undoes changes made during a transaction.
SAVEPOINT: Sets a point within a transaction to which you can later roll back.
Other Important Keywords and Operators:
AND, OR, NOT: Logical operators.
LIKE, IN, BETWEEN: Operators for pattern matching and range selection.
IS NULL, IS NOT NULL: Checks for null values.
JOIN (e.g., INNER JOIN, LEFT JOIN, RIGHT JOIN, FULL OUTER JOIN): Combines rows from two or more tables.
UNION, UNION ALL, INTERSECT, EXCEPT: Set operators for combining or comparing result sets.
CASE: Conditional expression.
PRIMARY KEY, FOREIGN KEY, UNIQUE, NOT NULL, DEFAULT, CHECK: Constraints for data integrity.