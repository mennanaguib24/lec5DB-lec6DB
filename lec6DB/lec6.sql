1- CHECK Constraint Examples
----------------------------------------------------
CREATE TABLE Employees (
    id NUMBER PRIMARY KEY,
    name VARCHAR2(100),
    age NUMBER CHECK (age >= 18)
);

CREATE TABLE Staff (
    id NUMBER PRIMARY KEY,
    name VARCHAR2(100),
    salary NUMBER CHECK (salary BETWEEN 3000 AND 10000)
);

ALTER TABLE Products
ADD CONSTRAINT chk_price CHECK (price > 0);

CREATE TABLE Students (
    id NUMBER PRIMARY KEY,
    name VARCHAR2(100),
    grade CHAR(1) CHECK (grade IN ('A','B','C','D','E','F'))
);


2- Adding Constraints via ALTER TABLE
----------------------------------------------------
ALTER TABLE Customers
MODIFY email VARCHAR2(100) NOT NULL;

ALTER TABLE Users
ADD CONSTRAINT uk_username UNIQUE (username);

ALTER TABLE Orders
ADD CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id)
REFERENCES Customers(id);

ALTER TABLE Accounts
ADD CONSTRAINT chk_balance CHECK (balance >= 0);

ALTER TABLE Departments
ADD CONSTRAINT pk_dept PRIMARY KEY (dept_id);



3- Dropping Constraints
----------------------------------------------------
ALTER TABLE Employees
DROP CONSTRAINT chk_salary;

ALTER TABLE Users
DROP CONSTRAINT uk_email;

ALTER TABLE Products
DROP PRIMARY KEY;

ALTER TABLE Orders
DROP CONSTRAINT fk_order_customer;

ALTER TABLE Contacts
MODIFY phone NULL;




4- Renaming Constraints
----------------------------------------------------
-- Oracle
ALTER TABLE Students RENAME CONSTRAINT chk_age TO check_min_age;
ALTER TABLE Employees RENAME CONSTRAINT fk_emp_dept TO fk_employee_department;
ALTER TABLE Users RENAME CONSTRAINT SYS_C001234 TO pk_users_id;
ALTER TABLE Users RENAME CONSTRAINT uk_username TO uk_user_name;

-- SQL Server
EXEC sp_rename 'Students.chk_age', 'check_min_age', 'OBJECT';
EXEC sp_rename 'Employees.fk_emp_dept', 'fk_employee_department', 'OBJECT';

-- PostgreSQL
ALTER TABLE Students RENAME CONSTRAINT chk_age TO check_min_age;




5- Disabling Constraints
----------------------------------------------------
ALTER TABLE Orders
DISABLE CONSTRAINT fk_customer_order;

ALTER TABLE Products DISABLE ALL CONSTRAINTS;

ALTER TABLE Accounts
DISABLE CONSTRAINT chk_balance;

ALTER TABLE Departments
DISABLE CONSTRAINT pk_dept;

ALTER TABLE MyTable DISABLE ALL CONSTRAINTS;



6- Enabling Constraints
----------------------------------------------------
ALTER TABLE Orders
ENABLE CONSTRAINT fk_customer_order;

ALTER TABLE Products ENABLE ALL CONSTRAINTS;

ALTER TABLE Staff
ENABLE CONSTRAINT chk_salary;

ALTER TABLE Departments
ENABLE CONSTRAINT pk_dept;

ALTER TABLE MyTable ENABLE NOVALIDATE CONSTRAINT chk_balance;
