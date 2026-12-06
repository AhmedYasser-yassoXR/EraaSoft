CREATE TABLE Player (
id   NUMBER NOT NULL UNIQUE,
name VARCHAR2(100) UNIQUE,
age  NUMBER
);
CREATE TABLE Manger (
id     NUMBER NOT NULL,
name   VARCHAR2(100),
salary NUMBER(10, 2),
UNIQUE (id, name)
);
CREATE TABLE Manger_age (
id   NUMBER PRIMARY KEY,
name VARCHAR2(100),
age  NUMBER
);
SELECT object_name, object_type
FROM user_objects
WHERE object_name IN ('PLAYER', 'MANGER', 'MANGER_AGE')
ORDER BY object_name;