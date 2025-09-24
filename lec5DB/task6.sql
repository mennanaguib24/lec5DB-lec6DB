-- Create Language Table
CREATE TABLE Language (
    id   NUMBER PRIMARY KEY,
    name VARCHAR2(100) UNIQUE NOT NULL
);

-- Create Teacher Table
CREATE TABLE Teacher (
    id        NUMBER PRIMARY KEY,
    name      VARCHAR2(100) UNIQUE NOT NULL,
    salary    NUMBER,
    language_id NUMBER NOT NULL,
    CONSTRAINT fk_language FOREIGN KEY (language_id) REFERENCES Language(id)
);

-- Insert sample Languages
INSERT INTO Language (id, name) VALUES (1, 'English');
INSERT INTO Language (id, name) VALUES (2, 'French');

-- Insert sample Teachers
INSERT INTO Teacher (id, name, salary, language_id) 
VALUES (1, 'Ahmed', 15000, 1); -- Ahmed teaches English

INSERT INTO Teacher (id, name, salary, language_id) 
VALUES (2, 'Mona', 16000, 1); -- Mona teaches English

INSERT INTO Teacher (id, name, salary, language_id) 
VALUES (3, 'Sara', 14000, 2); -- Sara teaches French
