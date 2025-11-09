In SQL, each column must be assigned a data type that defines the kind of data it can store, such as integers, dates, text, or binary values. Choosing the correct data type is crucial for data integrity, query performance and efficient indexing.

Benefits of using the right data type:

Memory-efficient storage
Accurate operations (e.g., calculations, sorting)
Consistency in stored values
Validation of input data

--------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------
1.Numeric Data Types

Bigint : large integers
int   : standerd int
smallint :  small integers
tinyint    : very small int 
decimal    : point numbers
Numeric :  Similar to DECIMAL, used for precision data

money :: to stiore the monitory values

smallmoney  :: small monitory values

FLOAT :	Approximate numeric values
REAL  :	Similar to FLOAT, but with less precision


--------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------

2. Character and String Data Types

Char:   The maximum length of 8000 characters. (Fixed-Length non-Unicode Characters)

Varchar:     The maximum length of 8000 characters. (Variable-Length non-Unicode Characters)

Varchar(max):     The maximum length of 2^31 - 1 characters(SQL Server 2005 only). (Variable Length non-Unicode data)

Text:      The maximum length of 2,127,483,647 characters(Variable Length non-Unicode data)

alos it contains Nchar,Nvarchar ,Nvarchar(max)
Unicode Character String Data Types
Unicode data types are used to store characters from any language, supporting a wider variety of characters. These are given in below table.


Nchar   :The maximum length of 4000 characters(Fixed-Length Unicode Characters)

Nvarchar    :The maximum length of 4000 characters.(Variable-Length Unicode Characters)

Nvarchar(max)   :The maximum length of 2^31 - 1 characters(SQL Server 2005 only). (Variable Length Unicode data)


--------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------


3. Date and Time Data Type

DATE:     stores the data of date (year, month, day)
TIME:      stores the data of time (hour, minute,second)
DATETIME:       store both the data and time (year, month, day, hour, minute, second)


--------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------
4. Binary Data Types in SQL
Binary data types are used to store binary data such as images, videos or other file types. These include:

Binary	:  Fixed-length binary data.	8000 bytes
VarBinary  : 	Variable-length binary data.	8000 bytes
Image   : 	Stores binary data as images.	2,147,483,647 bytes

--------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------


5. Boolean Data Type in SQL
The BOOLEAN data types are used to store logical values, typically TRUE or FALSE. It is commonly used for flag fields or binary conditions.

--------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------- 


6. Special Data Types
SQL also supports some specialized data types for advanced use cases:

XML Data Type: Used to store XML data and manipulate XML structures in the database
Spatial Data Type (Geometry): stores planar spatial data, such as points, lines, and polygons, in a database table.