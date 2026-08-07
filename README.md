Employee Management System - SQL Mini Project

📌 Overview:

The Employee Management System is a SQL-based mini project developed using MySQL Workbench. It demonstrates fundamental database concepts by managing employee and department information through a relational database. The project focuses on designing an efficient database structure, performing CRUD operations, generating reports, and implementing security features.

🚀 Features:

Database and table creation
Employee & Department management
CRUD operations
SQL queries using:
WHERE
LIKE
IN
BETWEEN
ORDER BY
GROUP BY
HAVING
Aggregate Functions
Indexing for optimization
User creation and privilege management (DCL)

🛠️ Technologies Used:

MySQL Workbench

SQL

📂 Database Structure:

Departments Table
Column	Data Type
dept_id	INT
dept_name	VARCHAR(50)
location	VARCHAR(50)
Employees Table
Column	Data Type
emp_id	INT
emp_name	VARCHAR(50)
email	VARCHAR(100)
age	INT
salary	DECIMAL(10,2)
city	VARCHAR(50)
dept_id	INT
joining_date	DATE

📚 SQL Concepts Covered:

✅ DDL (CREATE, ALTER, DROP)
✅ DML (INSERT, UPDATE, DELETE)
✅ DQL (SELECT)
✅ Constraints
✅ Aggregate Functions
✅ GROUP BY
✅ HAVING
✅ Indexing
✅ DCL (GRANT)

📊 Sample Queries:

Display all employees
Employees from a specific department
Salary-based filtering
Employee count by department
Average salary by department
Highest and lowest salary
Total salary expenditure
City-wise salary report
