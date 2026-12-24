/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Table Creation
Topic        : College Training and Placement Management System
Purpose      : updating tables required for CO2
Author       : Soorya Sukumaran
Date         : 14-12-2026
--------------------------------------------------

#Change the city of a student
UPDATE Students
SET City = 'Kochi'
WHERE StudentID = 101;

SELECT * FROM Students
WHERE StudentID = 101;

#Update the CGPA of a student
UPDATE Students
SET CGPA = 9.20
WHERE StudentID = 102;

SELECT * FROM Students
WHERE StudentID = 102;

#Increase programme fee by 10%
UPDATE TrainingPrograms
SET Fee = Fee + (Fee * 0.10)
WHERE ProgramID = 201;

SELECT * FROM TrainingPrograms
WHERE ProgramID = 201;

#Change registration status from Registered to Completed
