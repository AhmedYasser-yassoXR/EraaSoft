-- 1

CREATE TABLE mr_employees (
    employee_id NUMBER,
    employee_name VARCHAR2(50),
    salary NUMBER,
    department_id NUMBER,
    job_title VARCHAR2(50)
);

INSERT INTO mr_employees VALUES (1, 'Ahmed', 5000, 10, 'Engineer');
INSERT INTO mr_employees VALUES (2, 'Ali', 6000, 10, 'Developer');
INSERT INTO mr_employees VALUES (3, 'Omar', 8000, 20, 'Manager');
INSERT INTO mr_employees VALUES (4, 'Sara', 9000, 20, 'Engineer');
INSERT INTO mr_employees VALUES (5, 'Mona', 5000, 30, 'Developer');
INSERT INTO mr_employees VALUES (6, 'Hassan', 7000, 30, 'Accountant');

SELECT *
FROM mr_employees
WHERE salary > ANY (
    SELECT salary
    FROM mr_employees
    WHERE department_id = 10
);


-- 2

SELECT *
FROM mr_employees
WHERE salary < ALL (
    SELECT salary
    FROM mr_employees
    WHERE department_id = 20
);


-- 3

CREATE TABLE mr_products (
    product_id NUMBER,
    product_name VARCHAR2(50),
    price NUMBER,
    category VARCHAR2(50)
);

INSERT INTO mr_products VALUES (1, 'Laptop', 2000, 'Electronics');
INSERT INTO mr_products VALUES (2, 'Phone', 1500, 'Electronics');
INSERT INTO mr_products VALUES (3, 'Chair', 1500, 'Furniture');
INSERT INTO mr_products VALUES (4, 'Book', 200, 'Education');

SELECT *
FROM mr_products
WHERE price IN (
    SELECT price
    FROM mr_products
    WHERE category = 'Electronics'
);


-- 4

CREATE TABLE mr_customers (
    customer_id NUMBER,
    customer_name VARCHAR2(50),
    city VARCHAR2(50)
);

INSERT INTO mr_customers VALUES (1, 'Ahmed', 'Cairo');
INSERT INTO mr_customers VALUES (2, 'Ali', 'Cairo');
INSERT INTO mr_customers VALUES (3, 'Sara', 'Alexandria');
INSERT INTO mr_customers VALUES (4, 'Omar', 'Giza');

CREATE TABLE mr_orders (
    order_id NUMBER,
    customer_id NUMBER,
    product_id NUMBER
);

INSERT INTO mr_orders VALUES (101, 1, 1);
INSERT INTO mr_orders VALUES (102, 2, 2);
INSERT INTO mr_orders VALUES (103, 3, 4);
INSERT INTO mr_orders VALUES (104, 4, 3);

SELECT customer_name
FROM mr_customers
WHERE customer_id IN (
    SELECT customer_id
    FROM mr_orders
    WHERE product_id IN (
        SELECT product_id
        FROM mr_products
        WHERE price > 1000
    )
);


-- 5

SELECT *
FROM mr_employees
WHERE job_title IN (
    SELECT job_title
    FROM mr_employees
    GROUP BY job_title
    HAVING COUNT(*) > 1
);


-- 6

CREATE TABLE mr_departments (
    department_id NUMBER,
    department_name VARCHAR2(50)
);

INSERT INTO mr_departments VALUES (10, 'IT');
INSERT INTO mr_departments VALUES (20, 'HR');
INSERT INTO mr_departments VALUES (30, 'Sales');
INSERT INTO mr_departments VALUES (40, 'Marketing');

SELECT *
FROM mr_departments
WHERE department_id IN (
    SELECT department_id
    FROM mr_employees
    GROUP BY department_id
    HAVING COUNT(*) > 1
);


-- 7

SELECT *
FROM mr_orders
WHERE customer_id IN (
    SELECT customer_id
    FROM mr_customers
    WHERE city IN (
        SELECT city
        FROM mr_customers
        WHERE customer_id IN (
            SELECT customer_id
            FROM mr_orders
        )
        GROUP BY city
        HAVING COUNT(*) > 1
    )
);


-- 8

CREATE TABLE mr_books (
    book_id NUMBER,
    book_title VARCHAR2(50),
    author_id NUMBER
);

INSERT INTO mr_books VALUES (1, 'Database', 10);
INSERT INTO mr_books VALUES (2, 'SQL Basics', 10);
INSERT INTO mr_books VALUES (3, 'Networking', 20);
INSERT INTO mr_books VALUES (4, 'Programming', 30);

SELECT *
FROM mr_books
WHERE author_id IN (
    SELECT author_id
    FROM mr_books
    GROUP BY author_id
    HAVING COUNT(*) > 1
);


-- 9

CREATE TABLE mr_students (
    student_id NUMBER,
    student_name VARCHAR2(50)
);

INSERT INTO mr_students VALUES (1, 'Ahmed');
INSERT INTO mr_students VALUES (2, 'Ali');
INSERT INTO mr_students VALUES (3, 'Mostafa');

CREATE TABLE mr_courses (
    course_id NUMBER,
    course_name VARCHAR2(50),
    professor_name VARCHAR2(50)
);

INSERT INTO mr_courses VALUES (101, 'SQL', 'Dr. Smith');
INSERT INTO mr_courses VALUES (102, 'Java', 'Dr. Smith');
INSERT INTO mr_courses VALUES (103, 'Math', 'Dr. John');

CREATE TABLE mr_enrollments (
    student_id NUMBER,
    course_id NUMBER
);

INSERT INTO mr_enrollments VALUES (1, 101);
INSERT INTO mr_enrollments VALUES (2, 102);
INSERT INTO mr_enrollments VALUES (3, 103);

SELECT student_name
FROM mr_students
WHERE student_id IN (
    SELECT student_id
    FROM mr_enrollments
    WHERE course_id IN (
        SELECT course_id
        FROM mr_courses
        WHERE professor_name = 'Dr. Smith'
    )
);


-- 10

SELECT *
FROM mr_employees
WHERE salary IN (
    SELECT salary
    FROM mr_employees
    WHERE department_id = 30
);