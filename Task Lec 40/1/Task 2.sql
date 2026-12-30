SELECT employee_name, department_name
FROM employees
JOIN departments USING (department_id);

SELECT order_id, customer_id, order_date, customer_name
FROM orders
JOIN customers USING (customer_id);



SELECT product_name, supplier_name
FROM products
JOIN suppliers USING (supplier_id);

SELECT student_name, course_name AS course_title
FROM students
JOIN enrollments USING (student_id)
JOIN courses USING (course_id);



SELECT invoice_id AS invoice_number, product_name
FROM invoices
JOIN products USING (product_id);



SELECT project_name, employee_name
FROM projects
JOIN employee_projects USING (project_id)
JOIN employees USING (employee_id);

SELECT author_name, book_name AS book_title
FROM authors
JOIN books USING (author_id);



SELECT order_id, order_date, amount, employee_id, employee_name
FROM sales_orders
JOIN employees USING (employee_id);



SELECT course_name, class_day, class_time, instructor_name
FROM course_schedules
JOIN instructors USING (instructor_id)
JOIN courses USING (course_id);



SELECT transaction_id, transaction_date, amount, account_id, account_holder_name
FROM transactions
JOIN accounts USING (account_id);