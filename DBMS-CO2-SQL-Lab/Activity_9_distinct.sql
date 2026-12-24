/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Table Creation
Topic        : College Training and Placement Management System
Purpose      : Retrieving unique records using DISTINCT
Author       : Soorya Sukumaran
Date         : 24-12-2026
--------------------------------------------------
*/

USE college_db;

#Display the different departments represented in the Students table

SELECT DISTINCT Department
FROM Students;

#Display the different cities from which students come

SELECT DISTINCT City
FROM Students;

#Display the different registration statuses

SELECT DISTINCT Status
FROM Registrations;

#Display the different semesters represented in the Students table

SELECT DISTINCT Semester
FROM Students;

#Display unique combinations of Department and City

SELECT DISTINCT Department, City
FROM Students;

#Display the different training programmes for which students have registered

SELECT DISTINCT TrainingPrograms.ProgramName
FROM TrainingPrograms
JOIN Registrations
ON TrainingPrograms.ProgramID = Registrations.ProgramID;