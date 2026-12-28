-- Healthcare Data Analysis | Shreesh Prakash | MySQL 8
-- Guided project based on the sample data and questions at
-- https://www.geeksforgeeks.org/sql/healthcare-data-analysis-using-sql/
-- Run the full file in a new Workbench tab. It never drops tables.
-- A second run keeps existing rows. Use a dedicated schema for this sample.

CREATE DATABASE IF NOT EXISTS healthcare_gfg CHARACTER SET utf8mb4;
USE healthcare_gfg;

-- 1. Define the seven tables. One admission links a patient to a visit.
CREATE TABLE IF NOT EXISTS patients (
    patient_id INT NOT NULL,
    name VARCHAR(150) NOT NULL,
    age INT,
    gender VARCHAR(20),
    PRIMARY KEY (patient_id)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS hospitals (
    hospital_id INT NOT NULL,
    hospital_name VARCHAR(200) NOT NULL,
    location VARCHAR(150),
    PRIMARY KEY (hospital_id)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS doctors (
    doctor_id INT NOT NULL,
    doctor_name VARCHAR(150) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    PRIMARY KEY (doctor_id)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS treatments (
    treatment_id INT NOT NULL,
    treatment_name VARCHAR(255) NOT NULL,
    PRIMARY KEY (treatment_id)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS diagnoses (
    diagnosis_id INT NOT NULL,
    diagnosis_name VARCHAR(255) NOT NULL,
    PRIMARY KEY (diagnosis_id)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS admissions (
    admission_id INT NOT NULL,
    patient_id INT,
    doctor_id INT,
    hospital_id INT,
    diagnosis_id INT,
    treatment_id INT,
    admission_date DATE,
    discharge_date DATE,
    PRIMARY KEY (admission_id),
    FOREIGN KEY (patient_id) REFERENCES patients (patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors (doctor_id),
    FOREIGN KEY (hospital_id) REFERENCES hospitals (hospital_id),
    FOREIGN KEY (diagnosis_id) REFERENCES diagnoses (diagnosis_id),
    FOREIGN KEY (treatment_id) REFERENCES treatments (treatment_id)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS billing (
    bill_id INT NOT NULL,
    patient_id INT,
    admission_id INT,
    bill_amount DECIMAL(10,2),
    PRIMARY KEY (bill_id),
    FOREIGN KEY (patient_id) REFERENCES patients (patient_id),
    FOREIGN KEY (admission_id) REFERENCES admissions (admission_id)
) ENGINE=InnoDB;

-- 2. Load the sample without replacing existing IDs.
START TRANSACTION;

INSERT INTO patients
    (patient_id, name, gender, age)
VALUES
    (1, 'John Smith', 'Male', 45),
    (2, 'Emily Johnson', 'Female', 32),
    (3, 'Michael Brown', 'Male', 58),
    (4, 'Sophia Williams', 'Female', 27),
    (5, 'David Miller', 'Male', 65),
    (6, 'Olivia Davis', 'Female', 41),
    (7, 'James Wilson', 'Male', 52),
    (8, 'Emma Anderson', 'Female', 36),
    (9, 'Robert Taylor', 'Male', 70),
    (10, 'Ava Thomas', 'Female', 29)
ON DUPLICATE KEY UPDATE patient_id = patients.patient_id;

INSERT INTO hospitals
    (hospital_id, location, hospital_name)
VALUES
    (1, 'New York', 'Central Clinic'),
    (2, 'Chicago', 'Riverbank Medical Center'),
    (3, 'Boston', 'Sunrise Hospital'),
    (4, 'Houston', 'Metro Health'),
    (5, 'Dallas', 'Wellness Center'),
    (6, 'Seattle', 'Lakeside Clinic'),
    (7, 'Denver', 'City Hospital'),
    (8, 'Detroit', 'Northern Health'),
    (9, 'Austin', 'Greenfield Medical'),
    (10, 'Phoenix', 'Southwest Hospital')
ON DUPLICATE KEY UPDATE hospital_id = hospitals.hospital_id;

INSERT INTO doctors
    (doctor_id, specialization, doctor_name)
VALUES
    (1, 'Cardiology', 'Dr. James Carter'),
    (2, 'Neurology', 'Dr. Sarah Wilson'),
    (3, 'Pulmonology', 'Dr. Robert Anderson'),
    (4, 'Oncology', 'Dr. Jennifer Brown'),
    (5, 'General Medicine', 'Dr. William Davis')
ON DUPLICATE KEY UPDATE doctor_id = doctors.doctor_id;

INSERT INTO treatments
    (treatment_id, treatment_name)
VALUES
    (1, 'Oxygen Therapy'),
    (2, 'Medication'),
    (3, 'Inhalers'),
    (4, 'Radiation Therapy'),
    (5, 'Surgery'),
    (6, 'Dialysis'),
    (7, 'Insulin Therapy'),
    (8, 'Physical Therapy'),
    (9, 'Pain Management'),
    (10, 'Blood Transfusion')
ON DUPLICATE KEY UPDATE treatment_id = treatments.treatment_id;

INSERT INTO diagnoses
    (diagnosis_id, diagnosis_name)
VALUES
    (1, 'Pneumonia'),
    (2, 'Hypertension'),
    (3, 'Asthma'),
    (4, 'Heart Disease'),
    (5, 'Liver Cirrhosis'),
    (6, 'Kidney Disease'),
    (7, 'Diabetes'),
    (8, 'Arthritis'),
    (9, 'Migraine'),
    (10, 'Anemia')
ON DUPLICATE KEY UPDATE diagnosis_id = diagnoses.diagnosis_id;

INSERT INTO admissions
    (admission_id, patient_id, admission_date, discharge_date, hospital_id, doctor_id, diagnosis_id, treatment_id)
VALUES
    (1, 1, '2024-01-05', '2024-01-12', 1, 1, 1, 1),
    (2, 2, '2024-01-10', '2024-01-18', 2, 2, 2, 2),
    (3, 3, '2024-01-15', '2024-01-22', 3, 3, 3, 3),
    (4, 4, '2024-02-01', '2024-02-15', 4, 4, 4, 4),
    (5, 5, '2024-02-10', '2024-02-20', 5, 5, 5, 5),
    (6, 6, '2024-02-15', '2024-02-25', 6, 1, 2, 6),
    (7, 7, '2024-03-01', '2024-03-10', 7, 2, 2, 7),
    (8, 8, '2024-03-05', '2024-03-15', 3, 3, 3, 8),
    (9, 9, '2024-03-10', '2024-03-20', 1, 4, 1, 9),
    (10, 10, '2024-03-15', '2024-03-25', 2, 5, 2, 10)
ON DUPLICATE KEY UPDATE admission_id = admissions.admission_id;

INSERT INTO billing
    (bill_id, admission_id, patient_id, bill_amount)
VALUES
    (1, 1, 1, 78000),
    (2, 2, 2, 76500),
    (3, 3, 3, 77000),
    (4, 4, 4, 76000),
    (5, 5, 5, 77500),
    (6, 6, 6, 78000),
    (7, 7, 7, 76500),
    (8, 8, 8, 77000),
    (9, 9, 9, 76000),
    (10, 10, 10, 77500)
ON DUPLICATE KEY UPDATE bill_id = billing.bill_id;

COMMIT;

-- 3. Analysis. Run from USE onward for repeat demos.
USE healthcare_gfg;

-- Q1. Which patients have a kidney disease diagnosis?
-- Expected empty result. The sample has no admission with diagnosis_id 6.
SELECT pt.patient_id, pt.name, pt.age, pt.gender,
       tx.treatment_name, doc.doctor_name, inv.bill_amount
FROM admissions AS visit
JOIN diagnoses AS dx USING (diagnosis_id)
JOIN patients AS pt USING (patient_id)
JOIN doctors AS doc USING (doctor_id)
JOIN treatments AS tx USING (treatment_id)
JOIN billing AS inv ON inv.admission_id = visit.admission_id
WHERE dx.diagnosis_name = 'Kidney Disease'
ORDER BY pt.patient_id;

-- Q2. How much did each hospital bill?
SELECT site.hospital_name, SUM(inv.bill_amount) AS total_bill
FROM billing AS inv
JOIN admissions AS visit USING (admission_id)
JOIN hospitals AS site USING (hospital_id)
GROUP BY site.hospital_name
ORDER BY site.hospital_name;

-- Q3. Who was discharged after 1 January 2024?
-- These dates and diagnoses come from the original admissions rows.
SELECT pt.patient_id, pt.name, dx.diagnosis_name, visit.discharge_date
FROM admissions AS visit
JOIN diagnoses AS dx USING (diagnosis_id)
JOIN patients AS pt USING (patient_id)
WHERE visit.discharge_date > DATE '2024-01-01'
ORDER BY pt.patient_id, visit.admission_id;

-- Q4. What is the mean patient age for each treatment?
SELECT tx.treatment_name, AVG(pt.age) AS average_age
FROM admissions AS visit
JOIN treatments AS tx USING (treatment_id)
JOIN patients AS pt USING (patient_id)
GROUP BY tx.treatment_name
ORDER BY tx.treatment_name;

-- Q5. Which five bills are the largest?
-- Patient ID breaks ties, including the two bills of 77000.
SELECT pt.patient_id, pt.name, inv.bill_amount
FROM billing AS inv
JOIN patients AS pt USING (patient_id)
ORDER BY inv.bill_amount DESC, pt.patient_id, inv.bill_id
LIMIT 5;
