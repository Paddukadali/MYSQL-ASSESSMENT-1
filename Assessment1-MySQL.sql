
CREATE DATABASE employee;
USE employee;


CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);
show databases;
show tables;
desc departments;
select * from departments;



CREATE TABLE location (
    location_id INT AUTO_INCREMENT PRIMARY KEY,
    location VARCHAR(30) NOT NULL UNIQUE
);
show databases;
show tables;
desc locations;
select * from locations;




CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    gender ENUM('M', 'F') NOT NULL,
    age INT CHECK (age >= 18),
    hire_date DATE DEFAULT (CURRENT_DATE),
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2),
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (location_id) REFERENCES location(location_id)
);
show databases;
show tables;
desc employees;
select * from employees;



ALTER TABLE employees 
ADD COLUMN email VARCHAR(100);
show databases;
show tables;
desc employees;
select * from employees;



ALTER TABLE employees 
MODIFY COLUMN designation VARCHAR(255);
show databases;
show tables;
desc employees;
select * from employees;



ALTER TABLE employees 
DROP COLUMN age;
show databases;
show tables;
desc employees;
select * from employees;



ALTER TABLE employees 
RENAME COLUMN hire_date TO date_of_joining;
show databases;
show tables;


RENAME TABLE departments TO departments_info;
show tables;

RENAME TABLE location TO locations;
show tables;


TRUNCATE TABLE employees;



DROP TABLE IF EXISTS employees;


DROP DATABASE IF EXISTS employee;
