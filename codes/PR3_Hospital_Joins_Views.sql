USE HospitalDB;

SELECT d.Doctor_Name, d.Specialization, dept.Department_Name
FROM Doctor d
INNER JOIN Department dept ON d.Department_ID = dept.Department_ID;

SELECT dept.Department_Name, d.Doctor_Name
FROM Department dept
LEFT JOIN Doctor d ON dept.Department_ID = d.Department_ID;

SELECT d.Doctor_Name, dept.Department_Name
FROM Doctor d
RIGHT JOIN Department dept ON d.Department_ID = dept.Department_ID;

SELECT p.Patient_Name, d.Doctor_Name, d.Specialization, pd.Visit_Date
FROM Patient p
JOIN Patient_Doctor pd ON p.Patient_ID = pd.Patient_ID
JOIN Doctor d ON pd.Doctor_ID = d.Doctor_ID;

SELECT p.Patient_Name, d.Doctor_Name, pd.Visit_Date
FROM Patient p
JOIN Patient_Doctor pd ON p.Patient_ID = pd.Patient_ID
JOIN Doctor d ON pd.Doctor_ID = d.Doctor_ID
WHERE d.Doctor_Name = 'Dr. Sharma';

SELECT Patient_Name, Age
FROM Patient
WHERE Age = (SELECT MAX(Age) FROM Patient);

SELECT Patient_Name, Age
FROM Patient
WHERE Age > (SELECT AVG(Age) FROM Patient);

SELECT Patient_Name
FROM Patient
WHERE Patient_ID IN (
    SELECT pd.Patient_ID
    FROM Patient_Doctor pd
    JOIN Doctor d ON pd.Doctor_ID = d.Doctor_ID
    JOIN Department dept ON d.Department_ID = dept.Department_ID
    WHERE dept.Department_Name = 'Cardiology'
);

SELECT Doctor_Name
FROM Doctor d
WHERE EXISTS (
    SELECT 1 FROM Patient_Doctor pd
    WHERE pd.Doctor_ID = d.Doctor_ID
);

CREATE OR REPLACE VIEW Patient_Doctor_View AS
SELECT p.Patient_Name, d.Doctor_Name, d.Specialization, pd.Visit_Date
FROM Patient p
JOIN Patient_Doctor pd ON p.Patient_ID = pd.Patient_ID
JOIN Doctor d ON pd.Doctor_ID = d.Doctor_ID;

SELECT * FROM Patient_Doctor_View;

CREATE OR REPLACE VIEW Patient_Visits AS
SELECT p.Patient_Name, d.Doctor_Name, pd.Visit_Date
FROM Patient p
JOIN Patient_Doctor pd ON p.Patient_ID = pd.Patient_ID
JOIN Doctor d ON pd.Doctor_ID = d.Doctor_ID
WHERE pd.Visit_Date >= '2026-08-01';

SELECT * FROM Patient_Visits;

SELECT d1.Doctor_Name AS Doctor1, d2.Doctor_Name AS Doctor2, d1.Department_ID
FROM Doctor d1
JOIN Doctor d2 ON d1.Department_ID = d2.Department_ID AND d1.Doctor_ID < d2.Doctor_ID;
