-- 1

CREATE TABLE sq_employees (
    employee_id NUMBER,
    employee_name VARCHAR2(50),
    salary NUMBER,
    department_id NUMBER
);

INSERT INTO sq_employees VALUES (1, 'John Smith', 5000, 10);
INSERT INTO sq_employees VALUES (2, 'Ahmed', 7000, 10);
INSERT INTO sq_employees VALUES (3, 'Ali', 3000, 20);
INSERT INTO sq_employees VALUES (4, 'Sara', 9000, 20);

SELECT employee_name
FROM sq_employees
WHERE salary > (SELECT AVG(salary) FROM sq_employees);


-- 2

CREATE TABLE sq_customers (
    customer_id NUMBER,
    customer_name VARCHAR2(50),
    city VARCHAR2(50)
);

INSERT INTO sq_customers VALUES (1, 'Omar', 'New York');
INSERT INTO sq_customers VALUES (2, 'Mona', 'Cairo');
INSERT INTO sq_customers VALUES (3, 'Hassan', 'New York');

CREATE TABLE sq_orders (
    order_id NUMBER,
    customer_id NUMBER,
    product_id NUMBER
);

INSERT INTO sq_orders VALUES (101, 1, 1);
INSERT INTO sq_orders VALUES (102, 1, 2);
INSERT INTO sq_orders VALUES (103, 1, 3);
INSERT INTO sq_orders VALUES (104, 2, 1);
INSERT INTO sq_orders VALUES (105, 3, 2);

SELECT customer_name
FROM sq_customers
WHERE customer_id IN (
    SELECT customer_id
    FROM sq_orders
    GROUP BY customer_id
    HAVING COUNT(*) = (
        SELECT MAX(COUNT(*))
        FROM sq_orders
        GROUP BY customer_id
    )
);


-- 3

CREATE TABLE sq_products (
    product_id NUMBER,
    product_name VARCHAR2(50),
    price NUMBER,
    category VARCHAR2(50)
);

INSERT INTO sq_products VALUES (1, 'Laptop', 20000, 'A');
INSERT INTO sq_products VALUES (2, 'Phone', 10000, 'A');
INSERT INTO sq_products VALUES (3, 'Mouse', 300, 'Accessories');
INSERT INTO sq_products VALUES (4, 'Keyboard', 500, 'Accessories');

SELECT *
FROM sq_products
WHERE price > ANY (
    SELECT price
    FROM sq_products
    WHERE category = 'Accessories'
);


-- 4

SELECT employee_name
FROM sq_employees
WHERE department_id = (
    SELECT department_id
    FROM sq_employees
    WHERE employee_name = 'John Smith'
);


-- 5

SELECT *
FROM sq_orders
WHERE customer_id IN (
    SELECT customer_id
    FROM sq_customers
    WHERE city = 'New York'
);


-- 6

CREATE TABLE sq_departments (
    department_id NUMBER,
    department_name VARCHAR2(50)
);

INSERT INTO sq_departments VALUES (10, 'IT');
INSERT INTO sq_departments VALUES (20, 'HR');
INSERT INTO sq_departments VALUES (30, 'Sales');

SELECT department_name
FROM sq_departments d
WHERE NOT EXISTS (
    SELECT 1
    FROM sq_employees e
    WHERE e.department_id = d.department_id
);


-- 7

CREATE TABLE sq_students (
    student_id NUMBER,
    student_name VARCHAR2(50)
);

INSERT INTO sq_students VALUES (1, 'Ahmed');
INSERT INTO sq_students VALUES (2, 'Ali');
INSERT INTO sq_students VALUES (3, 'Mostafa');

CREATE TABLE sq_enrollments (
    student_id NUMBER,
    course_id NUMBER
);

INSERT INTO sq_enrollments VALUES (1, 101);
INSERT INTO sq_enrollments VALUES (2, 102);

SELECT student_name
FROM sq_students
WHERE student_id NOT IN (
    SELECT student_id
    FROM sq_enrollments
);


-- 8

SELECT MAX(salary) AS second_highest_salary
FROM sq_employees
WHERE salary < (
    SELECT MAX(salary)
    FROM sq_employees
);


-- 9

SELECT *
FROM sq_products
WHERE price > (
    SELECT AVG(price)
    FROM sq_products
);


-- 10

SELECT customer_name
FROM sq_customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM sq_products p
    WHERE p.category = 'A'
    AND NOT EXISTS (
        SELECT 1
        FROM sq_orders o
        WHERE o.customer_id = c.customer_id
        AND o.product_id = p.product_id
    )
);