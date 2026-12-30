CREATE TABLE rj_employees (
    employee_id NUMBER,
    employee_name VARCHAR2(50),
    department_id NUMBER
);

INSERT INTO rj_employees VALUES (1, 'Ahmed', 10);
INSERT INTO rj_employees VALUES (2, 'Sara', 10);

CREATE TABLE rj_departments (
    department_id NUMBER,
    department_name VARCHAR2(50)
);

INSERT INTO rj_departments VALUES (10, 'IT');
INSERT INTO rj_departments VALUES (20, 'HR');

SELECT d.department_name, e.employee_name
FROM rj_employees e
RIGHT OUTER JOIN rj_departments d ON e.department_id = d.department_id;

CREATE TABLE rj_orders (
    order_id NUMBER,
    customer_id NUMBER
);

INSERT INTO rj_orders VALUES (101, 1);

CREATE TABLE rj_customers (
    customer_id NUMBER,
    customer_name VARCHAR2(50)
);

INSERT INTO rj_customers VALUES (1, 'Ali');
INSERT INTO rj_customers VALUES (2, 'Mona');

SELECT o.order_id, c.customer_name
FROM rj_orders o
RIGHT JOIN rj_customers c ON o.customer_id = c.customer_id;

CREATE TABLE rj_students (
    student_id NUMBER,
    student_name VARCHAR2(50),
    room_id NUMBER
);

INSERT INTO rj_students VALUES (1, 'Omar', 101);
INSERT INTO rj_students VALUES (2, 'Nour', NULL);

CREATE TABLE rj_enrollments (
    student_id NUMBER,
    course_id NUMBER
);

INSERT INTO rj_enrollments VALUES (1, 10);

CREATE TABLE rj_courses (
    course_id NUMBER,
    course_name VARCHAR2(50)
);

INSERT INTO rj_courses VALUES (10, 'SQL');
INSERT INTO rj_courses VALUES (20, 'Java');

SELECT c.course_name, s.student_name
FROM rj_students s
RIGHT JOIN rj_enrollments e ON s.student_id = e.student_id
RIGHT JOIN rj_courses c ON e.course_id = c.course_id;

CREATE TABLE rj_projects_assigned (
    employee_id NUMBER,
    project_id NUMBER
);

INSERT INTO rj_projects_assigned VALUES (2, 1);

CREATE TABLE rj_projects (
    project_id NUMBER,
    project_name VARCHAR2(50)
);

INSERT INTO rj_projects VALUES (1, 'Website');
INSERT INTO rj_projects VALUES (2, 'Mobile App');

SELECT p.project_name, e.employee_name
FROM rj_employees e
RIGHT OUTER JOIN rj_projects_assigned a ON e.employee_id = a.employee_id
RIGHT OUTER JOIN rj_projects p ON a.project_id = p.project_id;

CREATE TABLE rj_transactions (
    transaction_id NUMBER,
    amount NUMBER,
    method_id NUMBER
);

INSERT INTO rj_transactions VALUES (1001, 500, 1);

CREATE TABLE rj_payment_methods (
    method_id NUMBER,
    method_name VARCHAR2(50)
);

INSERT INTO rj_payment_methods VALUES (1, 'Cash');
INSERT INTO rj_payment_methods VALUES (2, 'Card');

SELECT m.method_name, t.transaction_id, t.amount
FROM rj_transactions t
RIGHT JOIN rj_payment_methods m ON t.method_id = m.method_id;

CREATE TABLE rj_books (
    book_id NUMBER,
    title VARCHAR2(50),
    author_id NUMBER
);

INSERT INTO rj_books VALUES (1, 'SQL Basics', 1);

CREATE TABLE rj_authors (
    author_id NUMBER,
    author_name VARCHAR2(50)
);

INSERT INTO rj_authors VALUES (1, 'Amr');
INSERT INTO rj_authors VALUES (2, 'Hana');

SELECT a.author_name, b.title
FROM rj_books b
RIGHT OUTER JOIN rj_authors a ON b.author_id = a.author_id;

CREATE TABLE rj_products (
    product_id NUMBER,
    product_name VARCHAR2(50),
    category_id NUMBER
);

INSERT INTO rj_products VALUES (1, 'Laptop', 1);

CREATE TABLE rj_categories (
    category_id NUMBER,
    category_name VARCHAR2(50)
);

INSERT INTO rj_categories VALUES (1, 'Electronics');
INSERT INTO rj_categories VALUES (2, 'Clothing');

SELECT c.category_name, p.product_name
FROM rj_products p
RIGHT JOIN rj_categories c ON p.category_id = c.category_id;

CREATE TABLE rj_dorm_rooms (
    room_id NUMBER
);

INSERT INTO rj_dorm_rooms VALUES (101);
INSERT INTO rj_dorm_rooms VALUES (102);

SELECT s.student_name, r.room_id
FROM rj_students s
RIGHT OUTER JOIN rj_dorm_rooms r ON s.room_id = r.room_id;

COMMIT;
