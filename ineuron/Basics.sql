
-- To create the Database

create DATABASE <-database name - > ;
--ex
create database DEXXA;

-- to use the database

use <-database-name->
--ex
use DEXXA;

-- Creating the table 

create table <-table name -> 
--ex
create table dexxa




--###############    DATATYPES      ##############################################
1.Numeric
2.char
3.date



-----------##################  NUMERIC     ###########################

int 
Bigint
smallint
tinyint
decimal

-----------##################  Char    ###########################

char 
varchar     ---------> variable memorey allocation / dynam,ic memory aaloocation (good for memory management and mostly used)
text----------> large capacity support



-----------##################  DATE AND TIME   ###########################

date
Time
text


--------------############## CONSTANTS     ####################

not null
primary key  --------> is a combination of unique and not null (unique + not null)
Unique
Default

-- when the primnary key of a table is useed in another table for referwence then iots known as the foreign key of the new table .
-- table can have a single primary key but can have the multiple  forign keys ..


--##############################################################################################################################################################################################################
--                    SQL TERMINOLOGIES
--##############################################################################################################################################################################################################

-- CREATE DATABASE
create database dexxa;

--use databse 
use dexxa;

--create table
CREATE TABLE dexxa_trash(e_id int ,    e_name VARCHAR);

--incerting the data into table 
INSERT INTO dexxa_trash (e_id , e_name) values (23453,'OMKAR')

-- update 

update dexxa set e_id = 100 where e_id = 112;


-- changing/atering the name of the database
ALTER database dexxa modify new = whatthefuck_niggr ;


-- IDENTITY KEYWORD -- manages the incrimental property ;

--ex

ALTER TABLE dexxa add pro_id int IDENTITY(1,5);

-- (1,5)== 1 is start from and 5 is incrremental valaue .COMMENT

