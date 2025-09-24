-- Create Employee Table
CREATE TABLE Employee (
    id   NUMBER PRIMARY KEY,
    name VARCHAR2(100) NOT NULL,
    age  NUMBER
);

-- Create Phone Table
CREATE TABLE Phone (
    id          NUMBER PRIMARY KEY,
    phoneNumber VARCHAR2(20) UNIQUE NOT NULL,
    employee_id NUMBER UNIQUE NOT NULL,
    CONSTRAINT fk_employee FOREIGN KEY (employee_id) REFERENCES Employee(id)
);

-- Insert sample Employees
INSERT INTO Employee (id, name, age) VALUES (1, 'Ahmed', 30);
INSERT INTO Employee (id, name, age) VALUES (2, 'Mona', 28);

-- Insert sample Phones (One-to-One relation)
INSERT INTO Phone (id, phoneNumber, employee_id) VALUES (1, '01011111111', 1); -- Ahmed's phone
INSERT INTO Phone (id, phoneNumber, employee_id) VALUES (2, '01022222222', 2); -- Mona's phone
