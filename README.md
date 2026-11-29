Employee Database Management - SQL DDL Operations
This repository demonstrates fundamental SQL Data Definition Language (DDL) commands using MySQL Workbench. The project walks through inspecting, altering, renaming, truncating, and dropping tables within an employee database.
📋 Database Overview
The initial database (employee) consists of three core tables:
- Departments
- Location
- Employee
Initial Employee Table Schema
FieldTypeNullKeyDefaultemployee_id
int
NO
PRI
NULL
employee_name
varchar(50)
YES

NULL
gender
enum('M','F')
YES

NULL
Age
int
YES

NULL
hire_date
date
YES

NULL
designation
varchar(100)
YES

NULL
salary
decimal(10,2)
YES

NULL
department_id
int
YES
MUL
NULL
location_id
int
YES
MUL
NULL
🛠️ SQL Operations Covered
1. Database & Schema Inspection
Viewing existing tables and checking their structural definitions:
SHOW TABLES;
DESC Departments;
DESC Location;
DESC Employee;
2. Altering Table Structure (ALTER)
Modifying columns in the Employee table to adapt to changing data requirements:
- Add a new column (email):
- ALTER TABLE Employee ADD email VARCHAR(100);
- Modify column data type (designation):
- ALTER TABLE Employee MODIFY designation VARCHAR(200);
- Drop an existing column (age):
- ALTER TABLE Employee DROP COLUMN age;
- Rename a column (hire_date to date_of_joining):
- ALTER TABLE Employee RENAME COLUMN hire_date TO date_of_joining;
- -- Or using CHANGE: ALTER TABLE Employee CHANGE hire_date date_of_joining DATE;
3. Renaming Tables (RENAME)
Updating table names for better clarity and consistency:
RENAME TABLE Departments TO Departments_Info;
RENAME TABLE Location TO Locations;
4. Truncating Table Data (TRUNCATE)
Removing all records from the Employee table while preserving its structure:
TRUNCATE TABLE Employee;
5. Dropping Tables & Database (DROP)
Permanently deleting the Employee table and the entire employee database:
DROP TABLE Employee;
DROP DATABASE employee;
