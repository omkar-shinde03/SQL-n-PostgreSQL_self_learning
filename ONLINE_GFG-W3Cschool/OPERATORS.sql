
SQL operators are symbols or keywords used to perform operations on data in SQL queries.

Perform operations like calculations, comparisons, and logical checks.
Enable filtering, calculating, and updating data in databases.
Essential for query optimization and accurate data management.

Types of SQL Operators
SQL operators can be categorized based on the type of operation they perform. Here are the primary types of SQL operators:

1.Arithmetic Operator
2.Comparison Operator
3.Logical Operator
4.Bitwise Operators
5.Compound Operators
6.Special Operators

----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

1.SQL Arithmetic Operators
Arithmetic operators in SQL are used to perform mathematical operations on numeric data types in SQL queries. Some common arithmetic operators:


+	: 
The addition is used to perform an addition operation on the data values.

-	: 
This operator is used for the subtraction of the data values.

/	: 
This operator works with the 'ALL' keyword and it calculates division operations.

*	: 
This operator is used for multiplying data values.

%	: 
Modulus is used to get the remainder when data is divided by another.


----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

2 . SQL Comparison Operators
Comparison Operators in SQL are used to compare one expression's value to other expressions. SQL supports 

different types of comparison operator, which are described below:

=	: Equal to.
>	: Greater than.
<	: Less than.
>=	: Greater than equal to.
<=	: Less than equal to.
<>	: Not equal to.

/*----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/


SQL Logical Operators
Logical Operators in SQL are used to combine or manipulate conditions in SQL queries to retrieve or manipulate data based on specified criteria..


AND	:
Logical AND compares two Booleans as expressions and returns true when both expressions are true.

OR	:
Logical OR compares two Booleans as expressions and returns true when one of the expressions is true.

NOT	:
Not takes a single Boolean as an argument and change its value from false to true or from true to false.


----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

SQL Bitwise Operators
Bitwise operators in SQL are used to perform bitwise operations on binary values in SQL queries, manipulating individual bits to perform logical operations at the bit level. Some SQL Bitwise Operators are:


&   : Bitwise AND operator

|   : Bitwise OR operator

^   : Bitwise XOR (exclusive OR) operator

~ : Bitwise NOT (complement) operator

<<  : Left shift operator

>> :    Right shift operator


----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------


SQL Compound Operators
Compound operators combine an operation with assignment. These operators modify the value of a column and store the result in the same column in a single step. Some Compound operators are:


+=

Add and assign

-=

Subtract and assign

*=

Multiply and assign

/=

Divide and assign

%=

Modulo and assign

&=

Bitwise AND and assign

^=

Bitwise XOR and assign

|=

Bitwise OR and assign




----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------


SQL Special Operators
SQL also provides several special operators that serve specific functions such as filtering data based on a range, checking for existence, and comparing sets of values.

ALL 	: 
ALL is used to select all records of a SELECT STATEMENT. It compares a value to every value in a list of results from a query. The ALL must be preceded by the comparison operators and evaluated to TRUE if the query returns no rows.

ANY	:
ANY compares a value to each value in a list of results from a query and evaluates to true if the result of an inner query contains at least one row.

BETWEEN	:
The SQL BETWEEN operator tests an expression against a range. The range consists of a beginning, followed by an AND keyword and an end expression.

IN	:
The IN operator checks a value within a set of values separated by commas and retrieves the rows from the table that match.

EXISTS	:
The EXISTS checks the existence of a result of a subquery. The EXISTS subquery tests whether a subquery fetches at least one row. When no data is returned then this operator returns 'FALSE'.  

SOME	:  SOME operator evaluates the condition between the outer and inner tables and evaluates to true if the final result returns any one row. If not, then it evaluates to false.

UNIQUE	 : The UNIQUE operator searches every unique row of a specified table.