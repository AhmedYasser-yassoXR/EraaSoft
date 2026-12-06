CREATE TABLE Employee (
    id   NUMBER PRIMARY KEY,
    name VARCHAR2(100),
    age  NUMBER
);

CREATE TABLE Phone (
    id          NUMBER PRIMARY KEY,
    phoneNumber VARCHAR2(30) NOT NULL,
    CONSTRAINT fk_phone_employee FOREIGN KEY (id) REFERENCES Employee(id)
);

ALTER TABLE Employee ADD CONSTRAINT fk_employee_phone
    FOREIGN KEY (id) REFERENCES Phone(id)
    DEFERRABLE INITIALLY DEFERRED;