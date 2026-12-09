create database hospital_management;
use hospital_management; 
CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(50) NOT NULL,
    gender VARCHAR(10),
    disease VARCHAR(50),
    doctor_name VARCHAR(50),
    treatment_cost DECIMAL(10,2) CHECK (treatment_cost >= 0),
    admission_date DATE
);
INSERT INTO patients
(patient_id, patient_name, gender, disease, doctor_name, treatment_cost, admission_date)
VALUES
(1, 'Sanjay', 'Male', 'Fever', 'Dr. Kumar', 5000, '2025-01-15'),
(2, 'sugu', 'Male', 'Diabetes', 'Dr. Priya', 15000, '2025-02-10'),
(3, 'Priya', 'Female', 'Fever', 'Dr. Kumar', 4500, '2024-06-20'),
(4, 'Divya', 'Female', 'Heart Disease', 'Dr. Raj', 50000, '2025-03-12'),
(5, 'Rahul', 'Male', 'Diabetes', 'Dr. Priya', 18000, '2025-04-18'),
(6, 'Mona', 'Female', 'Asthma', 'Dr. Kumar', 12000, '2024-08-25'),
(7, 'lokesh', 'Male', 'Heart Disease', 'Dr. Raj', 60000, '2025-05-14'),
(8, 'vanitha', 'Female', 'Fever', 'Dr. Kumar', 6000, '2025-07-22'),
(9, 'dinesh', 'Male', 'Asthma', 'Dr. Priya', 10000, '2024-11-05'),
(10, 'raji', 'Female', 'Diabetes', 'Dr. Raj', 20000, '2025-09-30');

select upper(patient_name) as result from patients;
select patient_name,month(admission_date) as month_,year(admission_date) as year_ from patients;
select patient_name from patients where year(admission_date) = '2025';
select disease, SUM(treatment_cost) AS total_treatment_cost FROM patients GROUP BY disease;
select doctor_name,avg(treatment_cost) as avgerage_cost from patients group by doctor_name;
select doctor_name,count(patient_id) as number_of_patients from patients group by doctor_name having count(patient_id) > 2;
select min(treatment_cost),max(treatment_cost) from patients;
