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
SELECT SUM(patients_count) AS Total_patients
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


--4)Identify the hospital that recorded the highest medical expenses. 
SELECT Hospital_Name, Medical_Expenses
FROM Hospital_Data
Order BY Medical_Expenses DESC LIMIT 1;


--5)Calculate the average medical expenses per day for each hospital. 
SELECT Hospital_Name, AVG(Medical_Expenses / (Discharge_Date - Admission_Date +1)) AS AVG_Expenses
FROM Hospital_Data
GROUP BY Hospital_Name;
--(Discharge_Date - Admission_Date + 1) calculates length of stay in days. The +1 includes both admission and discharge days.


--6)Find the patient with the longest stay by calculating the difference between Discharge Date and Admission Date. 
SELECT Hospital_Name, Department, Admission_date, Discharge_Date, (Discharge_Date - Admission_Date +1) AS Longest_stay
FROM Hospital_Data
ORDER BY Longest_stay DESC LIMIT 1;


--7)Count the total number of patients treated in each city.
SELECT Location, SUM(patients_count) AS Patients_treated
FROM Hospital_Data
GROUP BY Location
ORDER BY Patients_treated DESC;

--8)Calculate the average number of days patients spend in each department. 
SELECT Department, AVG(Discharge_date - Admission_date +1) AS AVG_Stay_Days
FROM Hospital_Data
GROUP BY Department
Order BY AVG_Stay_Days DESC;

--9)Find the department with the least number of patients. 
SELECT Department, SUM(patients_count) AS Least_patients
FROM Hospital_Data
GROUP BY Department
ORDER BY Least_patients ASC LIMIT 1;

--10)Group the data by month and calculate the total medical expenses for each month.
SELECT 
	EXTRACT(YEAR FROM Admission_Date) AS Year,
	EXTRACT(MONTH FROM Admission_Date) AS Month,
	SUM(Medical_Expenses) AS Total_Expenses
FROM Hospital_Data
GROUP BY YEAR, Month
ORDER BY YEAR, Month;

SELECT 
    TO_CHAR(Admission_Date, 'Mon YYYY') AS Month_Year,
    SUM(Medical_Expenses) AS Total_Expenses
FROM Hospital_Data
GROUP BY TO_CHAR(Admission_Date, 'YYYY-MM'), TO_CHAR(Admission_Date, 'Mon YYYY')
ORDER BY TO_CHAR(Admission_Date, 'YYYY-MM');