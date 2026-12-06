CREATE TABLE Doctor (
    id     NUMBER PRIMARY KEY,
    name   VARCHAR2(100),
    salary NUMBER(10, 2)
);

CREATE TABLE Patient (
    id   NUMBER PRIMARY KEY,
    name VARCHAR2(100),
    age  NUMBER
);

CREATE TABLE Doctor_Patient (
    doctor_id  NUMBER REFERENCES Doctor(id),
    patient_id NUMBER REFERENCES Patient(id),
    PRIMARY KEY (doctor_id, patient_id)
);