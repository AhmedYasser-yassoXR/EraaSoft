-- 1

CREATE TABLE sr_employees (
    employee_id NUMBER,
    employee_name VARCHAR2(50),
    salary NUMBER,
    department_id NUMBER,
    manager_id NUMBER,
    hire_date DATE
);

INSERT INTO sr_employees VALUES (101, 'Alice', 5000, 10, 103, DATE '2022-01-10');
INSERT INTO sr_employees VALUES (102, 'Ahmed', 7000, 10, 103, DATE '2024-05-15');
INSERT INTO sr_employees VALUES (103, 'Omar', 9000, 20, NULL, DATE '2020-03-20');

SELECT *
FROM sr_employees
WHERE salary = (
    SELECT MAX(salary)
    FROM sr_employees
);


-- 2

SELECT employee_name
FROM sr_employees
WHERE department_id = (
    SELECT department_id
    FROM sr_employees
    WHERE employee_name = 'Alice'
);


-- 3

CREATE TABLE sr_products (
    product_id NUMBER,
    product_name VARCHAR2(50),
    price NUMBER
);

INSERT INTO sr_products VALUES (1, 'Laptop', 20000);
INSERT INTO sr_products VALUES (2, 'Phone', 10000);
INSERT INTO sr_products VALUES (3, 'Mouse', 300);

SELECT *
FROM sr_products
WHERE price = (
    SELECT MIN(price)
    FROM sr_products
);


-- 4

CREATE TABLE sr_departments (
    department_id NUMBER,
    department_name VARCHAR2(50)
);

INSERT INTO sr_departments VALUES (10, 'IT');
INSERT INTO sr_departments VALUES (20, 'HR');

SELECT department_name
FROM sr_departments
WHERE department_id = (
    SELECT department_id
    FROM sr_employees
    WHERE salary = (
        SELECT MAX(salary)
        FROM sr_employees
    )
);


-- 5

SELECT employee_name AS manager_name
FROM sr_employees
WHERE employee_id = (
    SELECT manager_id
    FROM sr_employees
    WHERE hire_date = (
        SELECT MAX(hire_date)
        FROM sr_employees
    )
);


-- 6

SELECT employee_name, salary
FROM sr_employees
WHERE salary = (
    SELECT AVG(salary)
    FROM sr_employees
);


-- 7

CREATE TABLE sr_orders (
    order_id NUMBER,
    order_date DATE
);

INSERT INTO sr_orders VALUES (1, DATE '2023-01-10');
INSERT INTO sr_orders VALUES (2, DATE '2024-02-15');
INSERT INTO sr_orders VALUES (3, DATE '2025-03-20');

SELECT *
FROM sr_orders
WHERE order_date = (
    SELECT MIN(order_date)
    FROM sr_orders
);


-- 8

SELECT employee_name, salary
FROM sr_employees
WHERE salary > (
    SELECT salary
    FROM sr_employees
    WHERE employee_id = 101
);


-- 9

CREATE TABLE sr_students (
    student_id NUMBER,
    student_name VARCHAR2(50),
    gpa NUMBER(3,2)
);

INSERT INTO sr_students VALUES (1, 'John Doe', 3.50);
INSERT INTO sr_students VALUES (2, 'Ali', 3.50);
INSERT INTO sr_students VALUES (3, 'Sara', 3.80);

SELECT student_name
FROM sr_students
WHERE gpa = (
    SELECT gpa
    FROM sr_students
    WHERE student_name = 'John Doe'
)
AND student_name <> 'John Doe';


-- 10

CREATE TABLE sr_books (
    book_id NUMBER,
    book_title VARCHAR2(50),
    price NUMBER,
    category VARCHAR2(50)
);

INSERT INTO sr_books VALUES (1, 'Physics', 500, 'Science');
INSERT INTO sr_books VALUES (2, 'Chemistry', 300, 'Science');
INSERT INTO sr_books VALUES (3, 'History', 500, 'History');
INSERT INTO sr_books VALUES (4, 'Math', 200, 'Education');

SELECT *
FROM sr_books
WHERE price = (
    SELECT MAX(price)
    FROM sr_books
    WHERE category = 'Science'
);