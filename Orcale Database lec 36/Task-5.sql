CREATE TABLE Doctor (
    id NUMBER PRIMARY KEY,
    name VARCHAR2(100),
    salary NUMBER(10, 2)
);

CREATE TABLE Patient (
    id NUMBER PRIMARY KEY,
    name VARCHAR2(100),
    age NUMBER
);

CREATE TABLE Doctor_Patient (
    doctor_id NUMBER REFERENCES Doctor(id),
    patient_id NUMBER REFERENCES Patient(id),
    PRIMARY KEY (doctor_id, patient_id)
);

SELECT c.table_name, c.column_name, k.constraint_type, p.table_name AS parent_table, k.status
FROM user_tab_columns c
LEFT JOIN user_cons_columns a ON a.table_name = c.table_name AND a.column_name = c.column_name
LEFT JOIN user_constraints k ON k.constraint_name = a.constraint_name
LEFT JOIN user_constraints p ON p.constraint_name = k.r_constraint_name
WHERE c.table_name IN ('DOCTOR', 'PATIENT', 'DOCTOR_PATIENT')
ORDER BY c.table_name, c.column_id, k.constraint_type;