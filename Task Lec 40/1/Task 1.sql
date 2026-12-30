CREATE TABLE departments (
    department_id NUMBER,
    department_name VARCHAR2(50)
);

INSERT INTO departments VALUES (1, 'IT');
INSERT INTO departments VALUES (2, 'HR');

CREATE TABLE employees (
    employee_id NUMBER,
    employee_name VARCHAR2(50),
    department_id NUMBER,
    job_id NUMBER
);

INSERT INTO employees VALUES (1, 'Ahmed', 1, 1);
INSERT INTO employees VALUES (2, 'Mohamed', 2, 2);

SELECT employee_name, department_name
FROM employees
NATURAL JOIN departments;

CREATE TABLE customers (
    customer_id NUMBER,
    customer_name VARCHAR2(50)
);

INSERT INTO customers VALUES (1, 'Ali');
INSERT INTO customers VALUES (2, 'Omar');

SELECT * FROM CUSTOMERS c ;

CREATE TABLE orders (
    order_id NUMBER,
    customer_id NUMBER,
    order_date DATE
);

INSERT INTO orders VALUES (101, 1, DATE '2026-01-10');
INSERT INTO orders VALUES (102, 2, DATE '2026-01-15');

SELECT order_id, customer_id, order_date, customer_name
FROM orders
NATURAL JOIN customers;


CREATE TABLE students (
    student_id NUMBER,
    student_name VARCHAR2(50)
);

INSERT INTO students VALUES (1, 'Mostafa');
INSERT INTO students VALUES (2, 'Youssef');

CREATE TABLE courses (
    course_id NUMBER,
    course_name VARCHAR2(50)
);

INSERT INTO courses VALUES (1, 'Database');
INSERT INTO courses VALUES (2, 'Programming');

CREATE TABLE enrollments (
    student_id NUMBER,
    course_id NUMBER
);

INSERT INTO enrollments VALUES (1, 1);
INSERT INTO enrollments VALUES (2, 2);

SELECT student_name, course_name
FROM students
NATURAL JOIN enrollments
NATURAL JOIN courses;


CREATE TABLE projects (
    project_id NUMBER,
    project_name VARCHAR2(50)
);

INSERT INTO projects VALUES (1, 'Website');
INSERT INTO projects VALUES (2, 'Mobile App');

CREATE TABLE employee_projects (
    employee_id NUMBER,
    project_id NUMBER
);

INSERT INTO employee_projects VALUES (1, 1);
INSERT INTO employee_projects VALUES (2, 2);

SELECT project_name, employee_name
FROM projects
NATURAL JOIN employee_projects
NATURAL JOIN employees;


CREATE TABLE products (
    product_id NUMBER,
    product_name VARCHAR2(50),
    supplier_id NUMBER
);

INSERT INTO products VALUES (1, 'Laptop', 1);
INSERT INTO products VALUES (2, 'Phone', 2);

CREATE TABLE invoices (
    invoice_id NUMBER,
    product_id NUMBER,
    amount NUMBER
);

INSERT INTO invoices VALUES (1, 1, 25000);
INSERT INTO invoices VALUES (2, 2, 15000);

SELECT invoice_id, product_id, amount, product_name
FROM invoices
NATURAL JOIN products;


CREATE TABLE authors (
    author_id NUMBER,
    author_name VARCHAR2(50)
);

INSERT INTO authors VALUES (1, 'Naguib Mahfouz');
INSERT INTO authors VALUES (2, 'Taha Hussein');

CREATE TABLE books (
    book_id NUMBER,
    book_name VARCHAR2(50),
    author_id NUMBER
);

INSERT INTO books VALUES (1, 'The Cairo Trilogy', 1);
INSERT INTO books VALUES (2, 'The Days', 2);

SELECT book_id, book_name, author_id, author_name
FROM books
NATURAL JOIN authors;


CREATE TABLE instructors (
    instructor_id NUMBER,
    instructor_name VARCHAR2(50)
);

INSERT INTO instructors VALUES (1, 'Hassan');
INSERT INTO instructors VALUES (2, 'Khaled');

CREATE TABLE class_schedules (
    class_id NUMBER,
    class_day VARCHAR2(20),
    class_time VARCHAR2(20),
    instructor_id NUMBER
);

INSERT INTO class_schedules VALUES (1, 'Sunday', '10 AM', 1);
INSERT INTO class_schedules VALUES (2, 'Monday', '12 PM', 2);

SELECT class_id, class_day, class_time, instructor_id, instructor_name
FROM class_schedules
NATURAL JOIN instructors;


CREATE TABLE suppliers (
    supplier_id NUMBER,
    supplier_name VARCHAR2(50)
);

INSERT INTO suppliers VALUES (1, 'Dell');
INSERT INTO suppliers VALUES (2, 'Samsung');

SELECT supplier_name, product_name
FROM suppliers
NATURAL JOIN products;


CREATE TABLE shipping (
    shipping_id NUMBER,
    order_id NUMBER,
    shipping_address VARCHAR2(100)
);

INSERT INTO shipping VALUES (1, 101, 'Cairo');
INSERT INTO shipping VALUES (2, 102, 'Alexandria');

SELECT *
FROM orders
NATURAL JOIN shipping;


CREATE TABLE jobs (
    job_id NUMBER,
    job_title VARCHAR2(50)
);

INSERT INTO jobs VALUES (1, 'Developer');
INSERT INTO jobs VALUES (2, 'Manager');

SELECT employee_name, job_title
FROM employees
NATURAL JOIN jobs;