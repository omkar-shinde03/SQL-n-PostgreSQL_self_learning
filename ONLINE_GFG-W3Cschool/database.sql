
Creating Database:

To create a new database in SQL, we use CREATE DATABASE command followed by the database name. Database names cannot contain spaces; if needed, an underscore (_) can be used instead.

Syntax:

CREATE DATABASE database_name;

ex:
CREATE DATABASE GeeksForGeeks;

or:
CREATE DATABASE IF NOT EXISTS GeeksForGeeks;

----------------------------------------------------------------------------------------------------------

Verifying Database Creation
To confirm that a new database has been created, use:

Query:

SHOW DATABASES;

----------------------------------------------------------------------------------------------------------

Switching to a Database (USE Command)
Once your database is created, we can switch to that database to begin adding tables, inserting data and performing queries. To switch to your new database, use the USE command.

Syntax:

USE database_name
Query:

USE GeeksForGeeks;

----------------------------------------------------------------------------------------------------------

Deleting a Database
If you ever want to delete a database, use:

Query:

DROP DATABASE GeeksForGeeks;

SQL DROP DATABASE IF EXISTS
To avoid any error while running the DROP DATABASE command use the IF EXISTS clause, which will delete the database only if it exists in the system.

Syntax

DROP DATABASE IF EXISTS Database_Name;


----------------------------------------------------------------------------------------------------------

SQL Query to Rename Database

Rename Database in SQL Server
In this example, we will use the ALTER command with MODIFY NAME clause to rename the database in SQL Server

ALTER DATABASE Test MODIFY NAME = Example

PostgreSQL:
For PostgreSQL, you can rename a database using the ALTER DATABASE command:

ALTER DATABASE current_database_name RENAME TO new_database_name;

----------------------------------------------------------------------------------------------------------


