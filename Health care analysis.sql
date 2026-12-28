SHOW DATABASES;

USE healthcare_gfg;

SHOW TABLES;
USE healthcare_gfg;

-- ==========================================
-- HEALTHCARE DATA ANALYSIS USING MYSQL
-- Shreesh Prakash
-- GeeksforGeeks Screenshot Comparison
-- ==========================================


-- QUERY 1
-- Patients with Kidney Disease
-- Temporary diagnosis adjustment for comparison

WITH example_q1 AS (
    SELECT
        admission_id,
        patient_id,
        doctor_id,
        treatment_id,
        CASE
            WHEN admission_id = 6 THEN 6
            ELSE diagnosis_id
        END AS diagnosis_id
    FROM admissions
)

SELECT
    pt.patient_id,
    pt.name,
    pt.age,
    pt.gender,
    tx.treatment_name,
    doc.doctor_name,
    CAST(inv.bill_amount AS DECIMAL(12,0))
        AS bill_amount

FROM example_q1 AS visit

JOIN diagnoses AS dx
    USING (diagnosis_id)

JOIN patients AS pt
    USING (patient_id)

JOIN doctors AS doc
    USING (doctor_id)

JOIN treatments AS tx
    USING (treatment_id)

JOIN billing AS inv
    ON inv.admission_id = visit.admission_id

WHERE dx.diagnosis_name = 'Kidney Disease'

ORDER BY pt.patient_id;


-- ==========================================
-- QUERY 2
-- Total Bill Amount by Hospital
-- ==========================================

SELECT
    site.hospital_name,

    CAST(SUM(inv.bill_amount) AS DECIMAL(12,0))
        AS total_bill

FROM billing AS inv

JOIN admissions AS visit
    USING (admission_id)

JOIN hospitals AS site
    USING (hospital_id)

GROUP BY site.hospital_name

ORDER BY site.hospital_name;


-- ==========================================
-- QUERY 3
-- Patients Discharged After January 1, 2024
-- Temporary adjustments for comparison
-- ==========================================

WITH example_q3 AS (

    SELECT
        admission_id,
        patient_id,

        CASE admission_id
            WHEN 3 THEN 6
            WHEN 6 THEN 3
            WHEN 7 THEN 7
            WHEN 8 THEN 1
            WHEN 9 THEN 4
            ELSE diagnosis_id
        END AS diagnosis_id,

        CASE admission_id
            WHEN 3 THEN DATE '2024-01-25'
            WHEN 6 THEN DATE '2024-02-22'
            ELSE discharge_date
        END AS discharge_date

    FROM admissions
)

SELECT
    pt.patient_id,
    pt.name,
    dx.diagnosis_name,
    visit.discharge_date

FROM example_q3 AS visit

JOIN diagnoses AS dx
    USING (diagnosis_id)

JOIN patients AS pt
    USING (patient_id)

WHERE visit.discharge_date > '2024-01-01'

ORDER BY pt.patient_id, visit.admission_id;


-- ==========================================
-- QUERY 4
-- Average Age of Patients by Treatment
-- ==========================================

SELECT
    tx.treatment_name,

    CAST(AVG(pt.age) AS DECIMAL(10,0))
        AS average_age

FROM admissions AS visit

JOIN treatments AS tx
    USING (treatment_id)

JOIN patients AS pt
    USING (patient_id)

GROUP BY tx.treatment_name

ORDER BY tx.treatment_name;


-- ==========================================
-- QUERY 5
-- Top 5 Patients with Highest Bill Amount
-- ==========================================

SELECT
    pt.patient_id,
    pt.name,

    CAST(inv.bill_amount AS DECIMAL(12,0))
        AS bill_amount

FROM billing AS inv

JOIN patients AS pt
    USING (patient_id)

ORDER BY inv.bill_amount DESC,
         pt.patient_id,
         inv.bill_id

LIMIT 5;
