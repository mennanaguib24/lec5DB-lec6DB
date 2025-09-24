Task1
1-Create Player table:
CREATE TABLE Player (
    id   NUMBER       NOT NULL,
    name VARCHAR2(100) UNIQUE,
    age  NUMBER,
    CONSTRAINT player_id_unique UNIQUE (id)
);


2-Create Manger table (id, name, salary)
--    id must be NOT NULL
--    (id, name) must be UNIQUE together

CREATE TABLE Manger (
    id     NUMBER       NOT NULL,
    name   VARCHAR2(100),
    salary NUMBER,
    CONSTRAINT manger_id_name_unique UNIQUE (id, name)
);


3-Create Manger2 table (id, name, age)
--    id must be NOT NULL and UNIQUE (Primary Key)
CREATE TABLE Manger2 (
    id   NUMBER       PRIMARY KEY,
    name VARCHAR2(100),
    age  NUMBER
);




-------------------------------------------------------------------