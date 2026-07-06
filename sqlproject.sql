CREATE DATABASE hospital_DB;
USE hospital_DB;
CREATE TABLE patient(
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    city VARCHAR(50),
    registration_date DATE
);
drop table patient;
select *from patient;
CREATE TABLE doctors(
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(50),
    specialization VARCHAR(50),
    experience_years INT
);
select *from doctors;
CREATE TABLE Appointments(
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    visit_date DATE,
    disease VARCHAR(50),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);
select *from Appointments;
CREATE TABLE billing (
    bill_id INT PRIMARY KEY,
    appointment_id INT,
    bill_amount DECIMAL(10,2),
    payment_date DATE,
    payment_mode VARCHAR(20),
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
);
select *from billing;
#patients table
SELECT COUNT(*) FROM patient;
SELECT gender, count(*) FROM patient group by gender;
SELECT city,COUNT(*) FROM patient group by city;
SELECT month(registration_date),count(*) from patient
GROUP BY month(registration_date);
SELECT *FROM patient WHERE registration_date > '2023-01-01';
SELECT
CASE
WHEN age BETWEEN 20 AND 30 THEN '20-30'
WHEN age BETWEEN 31 AND 40 THEN '31-40'
ELSE 'Other'
END AS age_group,
COUNT(*)
FROM patients
GROUP BY age_group;
SELECT AVG(age) FROM patient;
SELECT count(*) FROM patient WHERE age >60;
SELECT *FROM patient WHERE city='Chennai' AND registration_date >'2023-12-31';
select city,count(*) FROM patient GROUP BY city ORDER BY  COUNT(*) DESC LIMIT 5;

#doctors table;
SELECT count(*) from doctors;
SELECT specialization,count(*) from doctors GROUP BY specialization;
SELECT specialization,avg(experience_years) from doctors group by specialization;
SELECT *from doctors WHERE experience_years >10 ;
select doctor_name,specialization FROM doctors;
SELECT *FROM doctors ORDER BY experience_years DESC LIMIT 1;
SELECT *FROM DOCTORS ORDER BY experience_years asc LIMIT 1;
SELECT *FROM doctors WHERE doctor_id NOT IN (SELECT doctor_id FROM appointments);
select experience_years, COUNT(*) FROM doctor GROUP BY experience_years;
SELECT *FROM doctors ORDER BY experience_years DESC LIMIT 3;

#Appointment:
SELECT count(*) from Appointments;
select doctor_id,count(*) from Appointments GROUP BY doctor_id;
SELECT patient_id,COUNT(*) FROM Appointments GROUP BY patient_id;
SELECT MONTH(visit_date),COUNT(*) FROM appointments GROUP BY patient_id;
SELECT disease,count(*) FROM appointments GROUP BY disease;
SELECT disease,count(*) FROM Appointments GROUP BY disease order by count(*) desc limit 1;
SELECT patient_id,COUNT(*) FROM Appointments GROUP BY patient_id HAVING COUNT(*)>3;
SELECT doctor_id,COUNT(*) FROM appointments GROUP BY doctor_id having count(*)>50;
SELECT *FROM Appointments WHERE visit_date>=DATE_SUB(CURDATE(),interval 6 MONTH);
SELECT patient_id,MIN(visit_date) AS frist_visit,Max(visit_date) AS last_visit FROM appointments GROUP BY patient_id;

#BILLING TABLE
SELECT SUM(bill_amount) FROM billing;
SELECT AVG(bill_amount) FROM billing;
SELECT payment_mode,SUM(bill_amount) FROM billing GROUP BY payment_mode;
SELECT payment_mode,COUNT(*) FROM billing GROUP BY payment_mode;
SELECT MAX(bill_amount),MIN(bill_amount) FROM billing;
SELECT payment_date,SUM(bill_amount) FROM billing GROUP BY payment_date;
SELECT MONTH(payment_date),SUM(bill_amount) FROM billing GROUP BY MONTH(payment_date);
SELECT *FROM billing WHERE bill_amount>(SELECT AVG(bill_amount)FROM billing);
SELECT appointment_id,sum(bill_amount) FROM billing GROUP BY appointment_id HAVING SUM(bill_amount)>50000;
SELECT *FROM billing ORDER BY bill_amount DESC LIMIT 10;

#join
SELECT p.city, SUM(b.bill_amount)
FROM patients p
JOIN appointment a ON p.patient_id = a.patient_id
JOIN billing b ON a.appointment_id = b.appointment_id
GROUP BY p.city;
SELECT d.doctor_name, SUM(b.bill_amount)
FROM doctor d
JOIN appointment a ON d.doctor_id = a.doctor_id
JOIN billing b ON a.appointment_id = b.appointment_id
GROUP BY d.doctor_name;
SELECT d.specialization, SUM(b.bill_amount)
FROM doctor d
JOIN appointment a ON d.doctor_id = a.doctor_id
JOIN billing b ON a.appointment_id = b.appointment_id
GROUP BY d.specialization;

SELECT p.patient_name, SUM(b.bill_amount)
FROM patients p
JOIN appointment a ON p.patient_id = a.patient_id
JOIN billing b ON a.appointment_id = b.appointment_id
GROUP BY p.patient_name;

SELECT d.doctor_name, SUM(b.bill_amount)
FROM doctor d
JOIN appointment a ON d.doctor_id = a.doctor_id
JOIN billing b ON a.appointment_id = b.appointment_id
GROUP BY d.doctor_name
ORDER BY SUM(b.bill_amount) DESC
LIMIT 3;

SELECT patient_id, COUNT(*)
FROM appointment
GROUP BY patient_id
HAVING COUNT(*) > 1;

SELECT patient_id, COUNT(DISTINCT doctor_id)
FROM appointment
GROUP BY patient_id
HAVING COUNT(DISTINCT doctor_id) > 1;

SELECT a.disease, SUM(b.bill_amount)
FROM appointment a
JOIN billing b ON a.appointment_id = b.appointment_id
GROUP BY a.disease;

SELECT d.doctor_name, SUM(b.bill_amount) AS revenue
FROM doctor d
JOIN appointment a ON d.doctor_id = a.doctor_id
JOIN billing b ON a.appointment_id = b.appointment_id
GROUP BY d.doctor_name
ORDER BY revenue DESC;

SELECT p.patient_name, SUM(b.bill_amount)
FROM patients p
JOIN appointment a ON p.patient_id = a.patient_id
JOIN billing b ON a.appointment_id = b.appointment_id
GROUP BY p.patient_name
HAVING SUM(b.bill_amount) > 50000;

