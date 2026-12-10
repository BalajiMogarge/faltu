DROP DATABASE IF EXISTS HospitalDB;
CREATE DATABASE HospitalDB;
USE HospitalDB;

CREATE TABLE Department (
    Department_ID INT PRIMARY KEY,
    Department_Name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Doctor (
    Doctor_ID INT PRIMARY KEY,
    Doctor_Name VARCHAR(50) NOT NULL,
    Specialization VARCHAR(50),
    Department_ID INT,
    Salary DECIMAL(10,2) CHECK(Salary > 0),
    FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID)
);

CREATE TABLE Patient (
    Patient_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(50) NOT NULL,
    Age INT CHECK(Age > 0),
    Gender VARCHAR(20) DEFAULT 'Not Specified'
);

CREATE TABLE Patient_Doctor (
    Patient_ID INT,
    Doctor_ID INT,
    Visit_Date DATE NOT NULL,
    PRIMARY KEY (Patient_ID, Doctor_ID),
    FOREIGN KEY (Patient_ID) REFERENCES Patient(Patient_ID) ON DELETE CASCADE,
    FOREIGN KEY (Doctor_ID) REFERENCES Doctor(Doctor_ID)
);

INSERT INTO Department VALUES
(1, 'Cardiology'),
(2, 'Neurology'),
(3, 'Orthopedics'),
(4, 'Dermatology');

INSERT INTO Doctor VALUES
(101, 'Dr. Sharma', 'Cardiologist', 1, 80000),
(102, 'Dr. Patel', 'Neurologist', 2, 75000),
(103, 'Dr. Khan', 'Orthopedic', 3, 70000),
(104, 'Dr. Mehta', 'Dermatologist', 4, 65000),
(105, 'Dr. Rao', 'Cardiologist', 1, 85000);

INSERT INTO Patient VALUES
(1, 'Rahul', 25, 'Male'),
(2, 'Priya', 35, 'Female'),
(3, 'Amit', 45, 'Male'),
(4, 'Sneha', 30, 'Female'),
(5, 'Rohit', 60, 'Male');

INSERT INTO Patient_Doctor VALUES
(1, 101, '2026-08-25'),
(2, 102, '2026-08-26'),
(3, 103, '2026-08-27'),
(4, 104, '2026-08-28'),
(5, 101, '2026-08-29');

SELECT * FROM Patient;

SELECT * FROM Patient WHERE Age > 30;

SELECT * FROM Doctor WHERE Salary > 70000 AND Department_ID = 1;

SELECT * FROM Patient WHERE Gender = 'Male' OR Age > 50;

SELECT * FROM Patient WHERE Age BETWEEN 25 AND 45;

SELECT * FROM Patient WHERE Patient_Name LIKE 'R%';

SELECT * FROM Doctor WHERE Department_ID IN (1, 2);

UPDATE Patient SET Age = 26 WHERE Patient_ID = 1;

DELETE FROM Patient WHERE Patient_ID = 5;

SELECT COUNT(*) AS Total_Patients FROM Patient;

SELECT AVG(Age) AS Average_Age FROM Patient;

SELECT MAX(Salary) AS Highest_Salary FROM Doctor;

SELECT MIN(Salary) AS Lowest_Salary FROM Doctor;

SELECT SUM(Salary) AS Total_Salary FROM Doctor;

SELECT Department_ID, COUNT(*) AS Total_Doctors
FROM Doctor GROUP BY Department_ID;

SELECT Patient_Name FROM Patient
UNION
SELECT Doctor_Name FROM Doctor;

SELECT Patient_Name FROM Patient
UNION ALL
SELECT Doctor_Name FROM Doctor;

INSERT INTO Patient (Patient_ID, Patient_Name, Age, Gender)
SELECT 6, 'Neha', 28, 'Female';

SELECT * FROM Doctor ORDER BY Salary DESC;

SELECT DISTINCT Specialization FROM Doctor;
