


------------CRUD-------------
-- Create Read Update Delete -- 



-----------------CREATE--------------
CREATE TABLE Persons (
PersonID int PRIMARY KEY,
LastName varchar(255),
FirstName varchar(255),
Address varchar(255),
City varchar(255)
);


INSERT INTO dbo.Persons
(
PersonID
,LastName
,FirstName
,Address
,City
)
VALUES
(1,'Conrad','Baumann','1388 Parkwood Loop, STE 31','Lansing'),
(2, 'Adam', 'Reyes', '56 Front Way', 'Salem'),
(3, 'Keira', 'Delacruz', '2676 E Prospect Hill Ave', 'Lincoln');


-------------------READ---------------

-- syntax to retrieve all data from the table--
SELECT * FROM table_name;

-- syntax to retrieve filtered data from the table--
SELECT * FROM table_name WHERE condition;



ex:
SELECT * FROM persons;


--------------------UPDATE------------------

UPDATE table_name
SET column_1=value_1,column_2=value_2
WHERE condition;


ex:

UPDATE persons 
SET city = 'PUNE'
WHERE FirstName = 'keira';




--------------------DELETE------------------

-- syntax to delete all records from the table
DELETE FROM table_name;

-- syntax to delete specified records from the table
DELETE FROM table_name WHERE condition;


ex:

DELETE * FROm persons WHERE FirstName = 'keira';
