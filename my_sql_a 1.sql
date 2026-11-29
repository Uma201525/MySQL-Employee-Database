create database employee;
use employee;

create table Departments (
department_id Int primary key,
department_name varchar(100)
);

create table Location (
location_id int primary key,
location_name varchar(30)
);

create table employee (
employee_id int primary key,
employee_name varchar(50),
gender Enum ('M','F'),
Age int,
hire_date Date,
designation varchar(100),
salary Decimal (10,2),
department_id int,
location_id int,
foreign key (department_id) referenceS DEPARTMENTS (department_id),
foreign key (location_id) references location (location_id)
);

SHOW TABLES;
DESC Departments;
DESC Location;
DESC Employee;

SELECT * FROM Departments;
SELECT * FROM Location;
SELECT * FROM Employee;
ALTER TABLE Employee ADD email VARCHAR(100);
DESC Employee;

ALTER TABLE Employee MODIFY designation VARCHAR(200);
DESC Employee;

ALTER TABLE Employee DROP COLUMN age;
DESC Employee;

ALTER TABLE Employee
RENAME COLUMN hire_date TO date_of_joining;
DESC Employee;

SELECT * FROM Employee;
RENAME TABLE Departments TO Departments_Info;
SHOW TABLES;
DESC Departments_Info;

RENAME TABLE Location TO Locations;
SHOW TABLES;
DESC Locations;

SELECT * FROM Employee;
TRUNCATE TABLE Employee;
SELECT * FROM Employee;
SHOW TABLES;

DROP TABLE Employee;
SHOW TABLES;

DROP DATABASE employee;
SHOW DATABASES;

DROP DATABASE IF EXISTS employee;
CREATE DATABASE employees;
USE employees;
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

drop table locations;
 Create table if not exists locations(
 location_id int primary key,
 location_Name varchar(100) not null
 );
 use employees_db;
 drop table if exists locations;
 use employees_db;
 
 create table if not exists locations (
location_id int auto_increment primary key, 
location_name varchar(100) unique not null
);create table if not exists Employee(
Employee_id int primary key auto_increment,
First_Name varchar(50) Not Null,
Last_Name varchar(50) Not Null,
Gender char(1) check (gender in ('M', 'F')),
Age int check (age >= 18),
Employee_Email varchar(100) unique not null,
Hire_date DATE default (current_date),
Salary Decimal(10,2),
department_id int,
Location_id int ,
Foreign key (department_id) references department_info(department_id),
Foreign key (location_id) references locations(location_id)
);


show databases;














