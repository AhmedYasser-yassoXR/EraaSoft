--1
DROP TABLE Orders
CREATE TABLE Orders (
    order_id NUMBER CONSTRAINT pk_orders PRIMARY KEY,
    customer_id NUMBER,
    CONSTRAINT fk_customer_order
        FOREIGN KEY (customer_id) REFERENCES Customers(id)
);

ALTER TABLE Orders
ENABLE CONSTRAINT fk_customer_order;


-- 2.

CREATE TABLE Products (
    product_id NUMBER CONSTRAINT pk_products PRIMARY KEY,
    price NUMBER CONSTRAINT chk_product_price CHECK (price > 0),
    product_name VARCHAR2(100) CONSTRAINT uq_product_name UNIQUE
);

ALTER TABLE Products
ENABLE CONSTRAINT pk_products;

ALTER TABLE Products
ENABLE CONSTRAINT chk_product_price;

ALTER TABLE Products
ENABLE CONSTRAINT uq_product_name;


-- 3.

CREATE TABLE Staff (
    salary NUMBER CONSTRAINT chk_staff_salary
    CHECK (salary BETWEEN 3000 AND 10000)
);

ALTER TABLE Staff
ENABLE CONSTRAINT chk_staff_salary;


-- 4. 

CREATE TABLE Departments (
    dept_id NUMBER CONSTRAINT pk_departments PRIMARY KEY,
    dept_name VARCHAR2(100)
);

ALTER TABLE Departments
ENABLE CONSTRAINT pk_departments;

