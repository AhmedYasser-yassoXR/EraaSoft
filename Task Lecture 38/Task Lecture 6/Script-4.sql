
DROP TABLE Employees CASCADE CONSTRAINTS;

CREATE TABLE Departments (
    dept_id NUMBER PRIMARY KEY
);

-- Employees
CREATE TABLE Employees (
    age NUMBER CHECK (age >= 18),
    Empl_salary NUMBER CONSTRAINT chk_salary CHECK (Empl_salary >= 0),
    dept_id NUMBER CONSTRAINT fk_emp_dept
        REFERENCES Departments (dept_id)
);

-- Staff
DROP TABLE Staff;

CREATE TABLE Staff (
    salary NUMBER NOT NULL
);

ALTER TABLE Staff
ADD CONSTRAINT chk_staff_salary
CHECK (salary BETWEEN 3000 AND 10000);

-- Products
DROP TABLE Products;

CREATE TABLE Products (
    price NUMBER NOT NULL,
    product_id NUMBER PRIMARY KEY
);

ALTER TABLE Products
ADD CONSTRAINT chk_products_price CHECK (price > 0);

-- Students
DROP TABLE Students;

CREATE TABLE Students (
    grade VARCHAR2(1) NOT NULL
        CHECK (grade IN ('A', 'B', 'C', 'D', 'E', 'F')),
    age NUMBER CONSTRAINT chk_age CHECK (age >= 18)
);

-- Customers
CREATE TABLE Customers (
    id NUMBER PRIMARY KEY,
    email VARCHAR2(100)
);

ALTER TABLE Customers
MODIFY (email NOT NULL);

-- Users
DROP TABLE Users;

CREATE TABLE Users (
    email VARCHAR2(100) UNIQUE,
    id NUMBER CONSTRAINT pk_users_old PRIMARY KEY,
    username VARCHAR2(50)
        CONSTRAINT uq_users_username UNIQUE
);

-- Orders
DROP TABLE Orders;

CREATE TABLE Orders (
    customer_id NUMBER
);

ALTER TABLE Orders
ADD CONSTRAINT fk_orders_customer
FOREIGN KEY (customer_id) REFERENCES Customers (id);

-- Accounts
CREATE TABLE Accounts (
    balance NUMBER
);

ALTER TABLE Accounts
ADD CONSTRAINT chk_accounts_balance CHECK (balance >= 0);

-- Drop constraints
ALTER TABLE Employees DROP CONSTRAINT chk_salary;

ALTER TABLE Users DROP UNIQUE (email);

ALTER TABLE Products DROP PRIMARY KEY;

ALTER TABLE Orders DROP CONSTRAINT fk_orders_customer;

-- Contacts
CREATE TABLE Contacts (
    phone VARCHAR2(30) NOT NULL
);

ALTER TABLE Contacts MODIFY (phone NULL);

-- Rename constraints
ALTER TABLE Students
RENAME CONSTRAINT chk_age TO check_min_age;

ALTER TABLE Employees
RENAME CONSTRAINT fk_emp_dept TO fk_employee_department;

ALTER TABLE Users
RENAME CONSTRAINT pk_users_old TO pk_users_id;

ALTER TABLE Users
RENAME CONSTRAINT uq_users_username TO uk_user_name;


