DROP TABLE IF EXISTS Hospital_Data;
CREATE TABLE Hospital_Data (
	Hospital_Name VARCHAR(50) NOT NULL,
	Location VARCHAR(50),
	Department VARCHAR(50),
	Doctors_Count INT,
	Patients_Count INT,
	Admission_Date DATE,
	Discharge_Date DATE,
	Medical_Expenses NUMERIC(10,2)
);
-- Set date format to match CSV (DD-MM-YYYY)
SET datestyle = 'DMY';

SELECT * FROM Hospital_Data;

--Import Data into Hospital_Data Table:
COPY Hospital_Data(Hospital_Name, Location, Department, Doctors_Count, Patients_Count, Admission_Date, Discharge_Date, Medical_Expenses)
FROM 'E:\SQL notes\SQL micro Project\Hospital_Data.csv'
DELIMITER ','
CSV HEADER;

--1)Find the total number of patients across all hospitals.
SELECT SUM(patients_count) AS Total_pateints
FROM Hospital_Data;


--2)Retrieve the average count of doctors available in each hospital.
SELECT Hospital_Name, AVG(doctors_count) AS AVG_Doctors
FROM Hospital_Data
GROUP BY Hospital_Name;


--3)Find the top 3 hospital departments that have the highest number of patients. 
SELECT Department, SUM(patients_count) AS Total_patients
FROM Hospital_Data
GROUP BY Department
ORDER BY Total_patients DESC LIMIT 3;


--4)
