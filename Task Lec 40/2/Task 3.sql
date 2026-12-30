-- 1

CREATE TABLE fj_customers (
    customer_id NUMBER,
    customer_name VARCHAR2(50)
);

INSERT INTO fj_customers VALUES (1, 'Ahmed');
INSERT INTO fj_customers VALUES (2, 'Ali');

CREATE TABLE fj_orders (
    order_id NUMBER,
    customer_id NUMBER
);

INSERT INTO fj_orders VALUES (101, 1);
INSERT INTO fj_orders VALUES (102, 3);

SELECT c.customer_name, o.order_id
FROM fj_customers c
FULL OUTER JOIN fj_orders o
ON c.customer_id = o.customer_id;


-- 2

CREATE TABLE fj_employees (
    employee_id NUMBER,
    employee_name VARCHAR2(50),
    project_id NUMBER,
    department_id NUMBER
);

INSERT INTO fj_employees VALUES (1, 'Omar', 10, 1);
INSERT INTO fj_employees VALUES (2, 'Sara', NULL, NULL);

CREATE TABLE fj_projects (
    project_id NUMBER,
    project_name VARCHAR2(50)
);

INSERT INTO fj_projects VALUES (10, 'Website');
INSERT INTO fj_projects VALUES (20, 'Mobile App');

SELECT e.employee_name, p.project_name
FROM fj_employees e
FULL OUTER JOIN fj_projects p
ON e.project_id = p.project_id;


-- 3

CREATE TABLE fj_products (
    product_id NUMBER,
    product_name VARCHAR2(50),
    supplier_id NUMBER
);

INSERT INTO fj_products VALUES (1, 'Laptop', 10);
INSERT INTO fj_products VALUES (2, 'Phone', NULL);

CREATE TABLE fj_suppliers (
    supplier_id NUMBER,
    supplier_name VARCHAR2(50)
);

INSERT INTO fj_suppliers VALUES (10, 'Dell');
INSERT INTO fj_suppliers VALUES (20, 'Samsung');

SELECT p.product_name, s.supplier_name
FROM fj_products p
FULL OUTER JOIN fj_suppliers s
ON p.supplier_id = s.supplier_id;


-- 4

CREATE TABLE fj_students (
    student_id NUMBER,
    student_name VARCHAR2(50)
);

INSERT INTO fj_students VALUES (1, 'Mostafa');
INSERT INTO fj_students VALUES (2, 'Mona');

CREATE TABLE fj_courses (
    course_id NUMBER,
    course_name VARCHAR2(50)
);

INSERT INTO fj_courses VALUES (10, 'SQL');
INSERT INTO fj_courses VALUES (20, 'Java');

CREATE TABLE fj_enrollments (
    student_id NUMBER,
    course_id NUMBER
);

INSERT INTO fj_enrollments VALUES (1, 10);

SELECT s.student_name, c.course_name
FROM fj_students s
FULL OUTER JOIN fj_enrollments e
ON s.student_id = e.student_id
FULL OUTER JOIN fj_courses c
ON e.course_id = c.course_id;


-- 5

CREATE TABLE fj_authors (
    author_id NUMBER,
    author_name VARCHAR2(50)
);

INSERT INTO fj_authors VALUES (1, 'Ahmed');
INSERT INTO fj_authors VALUES (2, 'Hassan');

CREATE TABLE fj_books (
    book_id NUMBER,
    book_title VARCHAR2(50),
    author_id NUMBER
);

INSERT INTO fj_books VALUES (101, 'Database', 1);
INSERT INTO fj_books VALUES (102, 'Networking', NULL);

SELECT a.author_name, b.book_title
FROM fj_authors a
FULL OUTER JOIN fj_books b
ON a.author_id = b.author_id;


-- 6

CREATE TABLE fj_departments (
    department_id NUMBER,
    department_name VARCHAR2(50)
);

INSERT INTO fj_departments VALUES (1, 'IT');
INSERT INTO fj_departments VALUES (2, 'HR');

SELECT e.employee_name, d.department_name
FROM fj_employees e
FULL OUTER JOIN fj_departments d
ON e.department_id = d.department_id;


-- 7

CREATE TABLE fj_transactions (
    transaction_id NUMBER,
    amount NUMBER,
    method_id NUMBER
);

INSERT INTO fj_transactions VALUES (101, 500, 1);
INSERT INTO fj_transactions VALUES (102, 700, NULL);

CREATE TABLE fj_payment_methods (
    method_id NUMBER,
    method_name VARCHAR2(50)
);

INSERT INTO fj_payment_methods VALUES (1, 'Cash');
INSERT INTO fj_payment_methods VALUES (2, 'Visa');

SELECT t.transaction_id, t.amount, p.method_name
FROM fj_transactions t
FULL OUTER JOIN fj_payment_methods p
ON t.method_id = p.method_id;


-- 8

CREATE TABLE fj_region1 (
    customer_id NUMBER,
    customer_name VARCHAR2(50)
);

INSERT INTO fj_region1 VALUES (1, 'Ahmed');
INSERT INTO fj_region1 VALUES (2, 'Ali');

CREATE TABLE fj_region2 (
    customer_id NUMBER,
    customer_name VARCHAR2(50)
);

INSERT INTO fj_region2 VALUES (1, 'Ahmed');
INSERT INTO fj_region2 VALUES (3, 'Omar');

SELECT r1.customer_name AS region1_customer,
       r2.customer_name AS region2_customer
FROM fj_region1 r1
FULL OUTER JOIN fj_region2 r2
ON r1.customer_id = r2.customer_id;