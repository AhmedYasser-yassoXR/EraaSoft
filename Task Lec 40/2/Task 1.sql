CREATE TABLE lj_employees (
    employee_id NUMBER,
    employee_name VARCHAR2(50),
    department_id NUMBER
);

INSERT INTO lj_employees VALUES (1, 'Ahmed', 10);
INSERT INTO lj_employees VALUES (2, 'Sara', NULL);

CREATE TABLE lj_departments (
    department_id NUMBER,
    department_name VARCHAR2(50),
    manager_id NUMBER
);

INSERT INTO lj_departments VALUES (10, 'IT', 1);
INSERT INTO lj_departments VALUES (20, 'HR', NULL);

SELECT e.employee_name, d.department_name
FROM lj_employees e
LEFT OUTER JOIN lj_departments d ON e.department_id = d.department_id;

CREATE TABLE lj_products (
    product_id NUMBER,
    product_name VARCHAR2(50),
    category_id NUMBER
);

INSERT INTO lj_products VALUES (1, 'Laptop', 10);
INSERT INTO lj_products VALUES (2, 'Desk', NULL);

CREATE TABLE lj_categories (
    category_id NUMBER,
    category_name VARCHAR2(50)
);

INSERT INTO lj_categories VALUES (10, 'Electronics');

SELECT p.product_name, c.category_name
FROM lj_products p
LEFT JOIN lj_categories c ON p.category_id = c.category_id;

CREATE TABLE lj_students (
    student_id NUMBER,
    student_name VARCHAR2(50)
);

INSERT INTO lj_students VALUES (1, 'Ali');
INSERT INTO lj_students VALUES (2, 'Omar');

CREATE TABLE lj_courses (
    course_id NUMBER,
    course_name VARCHAR2(50)
);

INSERT INTO lj_courses VALUES (10, 'Database');

CREATE TABLE lj_enrollments (
    student_id NUMBER,
    course_id NUMBER
);

INSERT INTO lj_enrollments VALUES (1, 10);

SELECT s.student_name, c.course_name
FROM lj_students s
LEFT OUTER JOIN lj_enrollments e ON s.student_id = e.student_id
LEFT OUTER JOIN lj_courses c ON e.course_id = c.course_id;

CREATE TABLE lj_customers (
    customer_id NUMBER PRIMARY KEY,
    customer_name VARCHAR2(50)
);

INSERT INTO lj_customers VALUES (1, 'Mona');

CREATE TABLE lj_orders (
    order_id NUMBER,
    customer_id NUMBER REFERENCES lj_customers(customer_id)
);

INSERT INTO lj_orders VALUES (101, 1);
INSERT INTO lj_orders VALUES (102, NULL);

SELECT o.order_id, c.customer_name
FROM lj_orders o
LEFT JOIN lj_customers c ON o.customer_id = c.customer_id;

SELECT d.department_name, e.employee_name AS manager_name
FROM lj_departments d
LEFT OUTER JOIN lj_employees e ON d.manager_id = e.employee_id;

CREATE TABLE lj_books (
    book_id NUMBER,
    title VARCHAR2(50),
    author_id NUMBER
);

INSERT INTO lj_books VALUES (1, 'The Days', 10);
INSERT INTO lj_books VALUES (2, 'SQL Basics', NULL);

CREATE TABLE lj_authors (
    author_id NUMBER,
    author_name VARCHAR2(50)
);

INSERT INTO lj_authors VALUES (10, 'Taha Hussein');

SELECT b.title, a.author_name
FROM lj_books b
LEFT JOIN lj_authors a ON b.author_id = a.author_id;

CREATE TABLE lj_invoices (
    invoice_id NUMBER,
    amount NUMBER
);

INSERT INTO lj_invoices VALUES (101, 500);
INSERT INTO lj_invoices VALUES (102, 800);

CREATE TABLE lj_payments (
    invoice_id NUMBER,
    payment_status VARCHAR2(50)
);

INSERT INTO lj_payments VALUES (101, 'Paid');

SELECT i.invoice_id, i.amount, p.payment_status
FROM lj_invoices i
LEFT JOIN lj_payments p ON i.invoice_id = p.invoice_id;

CREATE TABLE lj_projects_assigned (
    employee_id NUMBER,
    project_name VARCHAR2(50)
);

INSERT INTO lj_projects_assigned VALUES (1, 'Website');

SELECT e.employee_name, p.project_name
FROM lj_employees e
LEFT JOIN lj_projects_assigned p ON e.employee_id = p.employee_id;

COMMIT;

