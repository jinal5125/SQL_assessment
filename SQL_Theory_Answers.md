# SQL Theory Assessment Answers

## 1. Introduction to SQL
**1. What is SQL, and why is it essential in database management?**
SQL (Structured Query Language) is the standard language used to communicate with relational databases. It is essential because it allows users to create, read, update, and delete data efficiently, ensuring data consistency and security.

**2. Explain the difference between DBMS and RDBMS.**
DBMS (Database Management System) stores data as files and may not support relationships. RDBMS (Relational DBMS) stores data in tables (rows and columns) and uses keys to establish relationships between tables, ensuring better data integrity.

**3. Describe the role of SQL in managing relational databases.**
SQL acts as the interface to the RDBMS. It is used to define the schema, manage access permissions, and perform complex queries across multiple tables.

**4. What are the key features of SQL?**
- High performance and scalability.
- Standardized language.
- Data integrity through constraints.
- Multi-user support and security.

---

## 2. SQL Syntax
**1. What are the basic components of SQL syntax?**
The components include Keywords (SELECT, FROM), Identifiers (Table/Column names), Constants, and Clauses (WHERE, ORDER BY).

**2. Write the general structure of an SQL SELECT statement.**
`SELECT column1, column2 FROM table_name WHERE condition ORDER BY column_name;`

**3. Explain the role of clauses in SQL statements.**
Clauses are used to filter (WHERE), group (GROUP BY), or sort (ORDER BY) data to refine the results of a query.

---

## 3. SQL Constraints
**1. What are constraints in SQL? List types.**
Constraints are rules applied to columns to limit the type of data. Types: NOT NULL, UNIQUE, PRIMARY KEY, FOREIGN KEY, CHECK, DEFAULT.

**2. How do PRIMARY KEY and FOREIGN KEY constraints differ?**
A PRIMARY KEY uniquely identifies each record in a table. A FOREIGN KEY links a column in one table to the Primary Key of another table to maintain referential integrity.

**3. What is the role of NOT NULL and UNIQUE constraints?**
NOT NULL ensures a column cannot have empty values. UNIQUE ensures all values in a column are different.

---

## 4. Main SQL Commands (DDL)
**1. Define DDL.**
Data Definition Language (DDL) is used to define or modify the structure of the database objects like tables and indexes (CREATE, ALTER, DROP).

**2. Explain CREATE command.**
CREATE is used to create new objects like databases or tables. Syntax: `CREATE TABLE table_name (col1 datatype, col2 datatype);`

**3. Purpose of data types?**
Data types ensure that only valid data (like numbers in an age column) is stored, saving memory and preventing errors.

---

## 5. ALTER Command
**1. What is the use of ALTER?**
ALTER is used to modify an existing table's structure without deleting it.

**2. How to add/modify/drop columns?**
- Add: `ALTER TABLE table_name ADD column_name datatype;`
- Modify: `ALTER TABLE table_name MODIFY column_name new_datatype;`
- Drop: `ALTER TABLE table_name DROP COLUMN column_name;`

---

## 6. DROP Command
**1. Function of DROP?**
DROP deletes the entire table or database, including its structure and all data.

**2. Implications?**
Once dropped, the data is permanently lost and cannot be recovered unless a backup exists.

---

## 7. Data Manipulation Language (DML)
**1. Define INSERT, UPDATE, DELETE.**
- INSERT: Adds new rows.
- UPDATE: Modifies existing rows.
- DELETE: Removes specific rows.

**2. Importance of WHERE clause?**
Without WHERE, UPDATE or DELETE will apply to ALL rows in the table, potentially causing massive data loss.

---

## 8. Data Query Language (DQL)
**1. What is SELECT?**
SELECT is used to retrieve data from one or more tables.

**2. Explain ORDER BY and WHERE.**
WHERE filters data based on a condition; ORDER BY sorts the output (ASC or DESC).

---

## 9. Data Control Language (DCL)
**1. Purpose of GRANT and REVOKE?**
GRANT gives users permissions to perform tasks; REVOKE takes those permissions away.

**2. Managing privileges?**
Admins use these to control who can view (SELECT), add (INSERT), or change (UPDATE) data.

---

## 10. Transaction Control Language (TCL)
**1. Purpose of COMMIT and ROLLBACK?**
COMMIT saves all changes permanently; ROLLBACK undoes changes made during the current transaction.

**2. How are transactions managed?**
Transactions bundle multiple commands; if one fails, ROLLBACK ensures the database remains in a consistent state.

---

## 11. SQL Joins
**1. Concept of JOIN and types.**
JOINs combine data from two tables.
- INNER JOIN: Matches in both.
- LEFT JOIN: All from left, matches from right.
- RIGHT JOIN: All from right, matches from left.
- FULL JOIN: All from both.

**2. How are they used?**
They use common columns (Primary/Foreign keys) to link related records.

---

## 12. SQL Group By
**1. What is GROUP BY?**
It groups rows that have the same values into summary rows, often used with COUNT, SUM, AVG.

**2. GROUP BY vs ORDER BY.**
GROUP BY organizes data into groups; ORDER BY merely sorts the final output.

---

## 13. SQL Stored Procedure
**1. What is it?**
A stored procedure is a prepared SQL code that you can save and reuse multiple times.

**2. Advantages?**
Faster execution, reduced network traffic, and better security.

---

## 14. SQL View
**1. What is a view?**
A view is a "virtual table" based on the result of an SQL query. It doesn't store data itself.

**2. Advantages?**
Simplifies complex queries and provides an extra layer of security by hiding sensitive columns.

---

## 15. SQL Triggers
**1. What is a trigger?**
A trigger is a set of SQL statements that automatically fire when an INSERT, UPDATE, or DELETE occurs.

**2. Types of triggers?**
BEFORE (runs before the action) and AFTER (runs after the action).

---

## 16. Introduction to PL/SQL
**1. What is PL/SQL?**
It is Procedural Language extension to SQL. It allows programming logic like loops and conditions.

**2. Benefits?**
Better performance, modularity, and ability to handle errors (exceptions).

---

## 17. PL/SQL Control Structures
**1. What are control structures?**
These are commands like IF-THEN, ELSIF, and LOOPS that control the flow of the program.

**2. Role in complex queries?**
They allow for decision-making and repetitive tasks that standard SQL cannot do alone.

---

## 18. SQL Cursors
**1. What is a cursor?**
A cursor is a pointer used to fetch rows one by one from a result set. Implicit cursors are automatic; Explicit cursors are user-defined.

**2. Why use Explicit cursors?**
They provide more control when dealing with multiple rows in a PL/SQL block.

---

## 19. Rollback and Commit Savepoint
**1. Concept of SAVEPOINT.**
SAVEPOINT creates a point in a transaction to which you can later roll back without undoing the entire transaction.

**2. When is it useful?**
Useful in complex transactions where you only want to undo a specific part of the work if an error occurs.
