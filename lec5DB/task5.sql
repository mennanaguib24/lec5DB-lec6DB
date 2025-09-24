-- Create Doctor Table
CREATE TABLE Doctor (
    id     NUMBER PRIMARY KEY,
    name   VARCHAR2(100) NOT NULL,
    salary NUMBER
);

-- Create Patient Table
CREATE TABLE Patient (
    id   NUMBER PRIMARY KEY,
    name VARCHAR2(100) NOT NULL,
    age  NUMBER
);

-- Create Join Table for Many-to-Many Relation
CREATE TABLE Doctor_Patient (
    doctor_id  NUMBER NOT NULL,
    patient_id NUMBER NOT NULL,
    CONSTRAINT fk_doctor FOREIGN KEY (doctor_id) REFERENCES Doctor(id),
    CONSTRAINT fk_patient FOREIGN KEY (patient_id) REFERENCES Patient(id),
    CONSTRAINT doctor_patient_pk PRIMARY KEY (doctor_id, patient_id)
);

-- Insert sample Doctors
INSERT INTO Doctor (id, name, salary) VALUES (1, 'Dr. Ahmed', 20000);
INSERT INTO Doctor (id, name, salary) VALUES (2, 'Dr. Mona', 25000);

-- Insert sample Patients
INSERT INTO Patient (id, name, age) VALUES (1, 'Sara', 30);
INSERT INTO Patient (id, name, age) VALUES (2, 'Ali', 40);

-- Map Relations (Many-to-Many)
INSERT INTO Doctor_Patient (doctor_id, patient_id) VALUES (1, 1); -- Dr. Ahmed with Sara
INSERT INTO Doctor_Patient (doctor_id, patient_id) VALUES (1, 2); -- Dr. Ahmed with Ali
INSERT INTO Doctor_Patient (doctor_id, patient_id) VALUES (2, 1); -- Dr. Mona with Sara
