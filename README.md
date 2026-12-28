# Healthcare Data Analysis Using MySQL

**Author:** Shreesh Prakash  
**Tools:** MySQL 8.0.46, MySQL Workbench  
**Domain:** Healthcare Analytics

## Project Overview

This project analyses a sample healthcare database to explore
patient demographics, hospital billing, treatment distribution
and discharge records.

The analysis uses seven interconnected relational tables and
SQL queries to answer five healthcare data analysis questions.

## Project Objectives

- Identify patients based on specific medical diagnoses.
- Analyse total billing amounts across hospitals.
- Examine patient discharge records.
- Calculate average patient age by treatment.
- Identify patients with the highest individual bills.

## Database Structure

| Table | Description | Records |
|---|---|---:|
| patients | Patient demographic information | 10 |
| doctors | Doctor details and specialisations | 5 |
| hospitals | Hospital names and locations | 10 |
| diagnoses | Medical diagnosis categories | 10 |
| treatments | Treatment categories | 10 |
| admissions | Admission and discharge records | 10 |
| billing | Patient billing information | 10 |
| **Total** | | **65** |

## SQL Concepts Used

- Database and Table Creation
- Primary Keys and Foreign Keys
- Data Insertion
- INNER JOIN
- WHERE
- GROUP BY
- ORDER BY
- Aggregate Functions
- Date Filtering
- LIMIT
- Common Table Expressions (comparison script)

## Analysis and Results

### 1. Patients Diagnosed with Kidney Disease

Identify patients diagnosed with Kidney Disease,
including treatment, attending doctor and billing details.

```sql
SELECT
    p.patient_id,
    p.name,
    p.age,
    p.gender,
    t.treatment_name,
    d.doctor_name,
    b.bill_amount
FROM patients p
JOIN admissions a
    ON p.patient_id = a.patient_id
JOIN diagnoses dg
    ON a.diagnosis_id = dg.diagnosis_id
JOIN treatments t
    ON a.treatment_id = t.treatment_id
JOIN doctors d
    ON a.doctor_id = d.doctor_id
JOIN billing b
    ON a.admission_id = b.admission_id
WHERE dg.diagnosis_name = 'Kidney Disease';
```

**Result**

The original dataset returns zero matching records.
Kidney Disease exists in the diagnosis table, but no
admission is associated with that diagnosis.

### 2. Total Bill Amount by Hospital

Calculate the total amount billed by each hospital.

```sql
SELECT
    h.hospital_name,
    SUM(b.bill_amount) AS total_bill
FROM hospitals h
JOIN admissions a
    ON h.hospital_id = a.hospital_id
JOIN billing b
    ON a.admission_id = b.admission_id
GROUP BY h.hospital_name
ORDER BY h.hospital_name;
```

**Output**

| Hospital Name | Total Bill |
|---|---:|
| Central Clinic | 154,000 |
| City Hospital | 76,500 |
| Lakeside Clinic | 78,000 |
| Metro Health | 76,000 |
| Riverbank Medical Center | 154,000 |
| Sunrise Hospital | 154,000 |
| Wellness Center | 77,500 |

**Finding**

Central Clinic, Riverbank Medical Center and Sunrise Hospital
recorded the highest billing amounts of 154,000 each.
Together, they accounted for 60% of total billing.

### 3. Patients Discharged After January 1, 2024

Retrieve patient details and diagnoses for discharges
after the specified date.

```sql
SELECT
    p.patient_id,
    p.name,
    dg.diagnosis_name,
    a.discharge_date
FROM patients p
JOIN admissions a
    ON p.patient_id = a.patient_id
JOIN diagnoses dg
    ON a.diagnosis_id = dg.diagnosis_id
WHERE a.discharge_date > '2024-01-01'
ORDER BY p.patient_id;
```

**Output**

| ID | Patient Name | Diagnosis | Discharge Date |
|---:|---|---|---|
| 1 | John Smith | Pneumonia | 2024-01-12 |
| 2 | Emily Johnson | Hypertension | 2024-01-18 |
| 3 | Michael Brown | Asthma | 2024-01-22 |
| 4 | Sophia Williams | Heart Disease | 2024-02-15 |
| 5 | David Miller | Liver Cirrhosis | 2024-02-20 |
| 6 | Olivia Davis | Hypertension | 2024-02-25 |
| 7 | James Wilson | Hypertension | 2024-03-10 |
| 8 | Emma Anderson | Asthma | 2024-03-15 |
| 9 | Robert Taylor | Pneumonia | 2024-03-20 |
| 10 | Ava Thomas | Hypertension | 2024-03-25 |

**Finding**

All ten patients in the sample were discharged after
January 1, 2024.

### 4. Average Age of Patients by Treatment

Calculate the average patient age associated with
each treatment category.

```sql
SELECT
    t.treatment_name,
    AVG(p.age) AS average_age
FROM patients p
JOIN admissions a
    ON p.patient_id = a.patient_id
JOIN treatments t
    ON a.treatment_id = t.treatment_id
GROUP BY t.treatment_name
ORDER BY t.treatment_name;
```

**Output**

| Treatment Name | Average Age |
|---|---:|
| Blood Transfusion | 29 |
| Dialysis | 41 |
| Inhalers | 58 |
| Insulin Therapy | 52 |
| Medication | 32 |
| Oxygen Therapy | 45 |
| Pain Management | 70 |
| Physical Therapy | 36 |
| Radiation Therapy | 27 |
| Surgery | 65 |

**Finding**

Pain Management had the highest recorded average age
of 70 years in this sample. Each treatment has only
one observation, which limits broader conclusions.

### 5. Top Five Patients with the Highest Bills

Identify the five largest individual patient bills.

```sql
SELECT
    p.patient_id,
    p.name,
    b.bill_amount
FROM patients p
JOIN billing b
    ON p.patient_id = b.patient_id
ORDER BY b.bill_amount DESC,
         p.patient_id ASC
LIMIT 5;
```

**Output**

| Patient ID | Patient Name | Bill Amount |
|---:|---|---:|
| 1 | John Smith | 78,000 |
| 6 | Olivia Davis | 78,000 |
| 5 | David Miller | 77,500 |
| 10 | Ava Thomas | 77,500 |
| 3 | Michael Brown | 77,000 |

**Finding**

John Smith and Olivia Davis recorded the highest
individual bills of 78,000 each.

## Key Performance Indicators

| Metric | Value |
|---|---:|
| Total Patients | 10 |
| Total Doctors | 5 |
| Total Hospitals | 10 |
| Hospitals with Billed Admissions | 7 |
| Total Admissions | 10 |
| Total Billing Amount | 770,000 |
| Average Bill Amount | 77,000 |
| Highest Individual Bill | 78,000 |
| Lowest Individual Bill | 76,000 |
| Average Patient Age | 45.5 years |

The sample dataset does not specify a currency.

## Project Files

- [Healthcare Analysis SQL](Healthcare_Analysis.sql)
-[Tutorial Output Comparison](Health%20care%20analysis.sql)

## How to Run the Project

1. Install MySQL Server and MySQL Workbench.
2. Download the Healthcare_Analysis.sql file.
3. Open the file in MySQL Workbench.
4. Execute the complete SQL script.
5. Select the healthcare_gfg database.
6. Review the five query results.
7. Optionally run the comparison script to examine
   differences in the tutorial screenshots.

## Data Validation

The original tutorial contains differences between its
sample admission records and two displayed query results.

The main analysis preserves the original sample records.

A separate comparison script demonstrates the tutorial's
displayed outputs using temporary query adjustments without
modifying the stored database.

## Conclusion

The project demonstrates how relational databases and SQL
can be used to explore healthcare records, compare hospital
billing and investigate patient and treatment information.

The dataset is intended for educational purposes and is
too small to support general clinical conclusions.

## Reference

This guided project is based on the sample dataset and
analytical questions provided by GeeksforGeeks.

[Healthcare Data Analysis Using SQL](https://www.geeksforgeeks.org/sql/healthcare-data-analysis-using-sql/)
