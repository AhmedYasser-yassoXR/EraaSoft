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

--علشان اظهر جدول العلاقات

ALTER TABLE Employee ADD CONSTRAINT fk_employee_phone
    FOREIGN KEY (id) REFERENCES Phone(id)
    DEFERRABLE INITIALLY DEFERRED;

SELECT c.table_name, c.column_name, c.data_type, fk.status AS id_link_status,
       parent.table_name AS linked_table
FROM user_tab_columns c
LEFT JOIN user_constraints fk ON fk.table_name = c.table_name
    AND fk.constraint_type = 'R' AND c.column_name = 'ID'
LEFT JOIN user_constraints parent ON parent.constraint_name = fk.r_constraint_name
WHERE c.table_name IN ('EMPLOYEE', 'PHONE')
ORDER BY c.table_name, c.column_id;