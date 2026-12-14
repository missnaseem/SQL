CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    disease VARCHAR(50),
    admission_date DATE,
    discharge_date DATE,
    bill_amount INT
);

INSERT INTO patients VALUES
(1, 'Ayesha', 25, 'Female', 'Fever', '2024-01-10', '2024-01-12', 3000),
(2, 'Rahul', 40, 'Male', 'Diabetes', '2024-01-05', '2024-01-20', 15000),
(3, 'Zoya', 30, 'Female', 'Covid', '2024-02-01', '2024-02-15', 25000),
(4, 'Arjun', 18, 'Male', 'Fracture', '2024-02-10', NULL, 12000),
(5, 'Fatima', 55, 'Female', 'BP', '2024-01-25', '2024-02-05', 18000),
(6, 'Imran', 35, 'Male', 'Fever', '2024-02-12', '2024-02-14', 4000);

-- All patients
SELECT * FROM patients;

-- Only Female patients
SELECT patient_name, age, gender
FROM patients
WHERE gender = 'Female';

-- Age greater than 30
SELECT patient_name, age
FROM patients
WHERE age > 30;

-- Fever patients
SELECT patient_name, disease
FROM patients
WHERE disease = 'Fever';

-- Bill less than 10000
SELECT patient_name, bill_amount
FROM patients
WHERE bill_amount < 10000;

-- Female AND age > 30
SELECT patient_name, age, gender
FROM patients
WHERE gender = 'Female' AND age > 30;

-- Fever OR Covid
SELECT patient_name, disease
FROM patients
WHERE disease IN ('Fever', 'Covid');

-- Bill BETWEEN 5000 AND 20000
SELECT patient_name, bill_amount
FROM patients
WHERE bill_amount BETWEEN 5000 AND 20000;

-- Discharge date is NULL
SELECT patient_name, discharge_date
FROM patients
WHERE discharge_date IS NULL;

-- Increase Fever patients bill by 500
UPDATE patients
SET bill_amount = bill_amount + 500
WHERE disease = 'Fever';

-- Change disease of patient_id 4 to Surgery
UPDATE patients
SET disease = 'Surgery'
WHERE patient_id = 4;

-- Set bill to 6000 where bill < 5000
UPDATE patients
SET bill_amount = 6000
WHERE bill_amount < 5000;

-- Delete patients with bill > 20000
DELETE FROM patients
WHERE bill_amount > 20000;

-- Delete Fever patients
DELETE FROM patients
WHERE disease = 'Fever';

-- Add new columns
ALTER TABLE patients
ADD COLUMN blood_group CHAR(5);

ALTER TABLE patients
ADD COLUMN doctor_name VARCHAR(50);

-- Change datatype of bill_amount
ALTER TABLE patients
ALTER COLUMN bill_amount TYPE BIGINT;

-- Drop column doctor_name
ALTER TABLE patients
DROP COLUMN doctor_name;

-- Rename column age to patient_age
ALTER TABLE patients
RENAME COLUMN age TO patient_age;

-- Insert full record
INSERT INTO patients
(patient_id, patient_name, patient_age, gender, disease, admission_date, discharge_date, bill_amount)
VALUES
(7, 'Sana', 28, 'Female', 'Migraine', '2024-02-20', NULL, 9000);

-- Insert partial record
INSERT INTO patients (patient_id, patient_name, bill_amount)
VALUES (8, 'Shifa', 10000);

-- Increase Fatima's bill by 2000
UPDATE patients
SET bill_amount = bill_amount + 2000
WHERE patient_name = 'Fatima';

-- Set disease to Under Observation where discharge_date is NULL
UPDATE patients
SET disease = 'Under Observation'
WHERE discharge_date IS NULL;

-- Change gender of patient_id 2 to Other
UPDATE patients
SET gender = 'Other'
WHERE patient_id = 2;

-- Delete patients with age > 60
DELETE FROM patients
WHERE patient_age > 60;

-- Delete BP disease patients
DELETE FROM patients
WHERE disease = 'BP';
