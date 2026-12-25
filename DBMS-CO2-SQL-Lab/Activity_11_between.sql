/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Table Creation
Topic        : College Training and Placement Management System
Purpose      : Retrieving records using BETWEEN operator
Author       : Soorya Sukumaran
Date         : 25-12-2026
--------------------------------------------------
*/

USE college_db;

#Display students whose CGPA is between 7.0 and 8.5

SELECT *
FROM Students
WHERE CGPA BETWEEN 7.0 AND 8.5;

#Display students whose CGPA is between 6.0 and 7.5

SELECT *
FROM Students
WHERE CGPA BETWEEN 6.0 AND 7.5;

#Display training programmes whose fees are between ₹3,000 and ₹8,000

SELECT *
FROM TrainingPrograms
WHERE Fee BETWEEN 3000 AND 8000;

#Display registrations with scores between 60 and 80

SELECT *
FROM Registrations
WHERE Score BETWEEN 60 AND 80;

#Display students whose semester is between 2 and 4

SELECT *
FROM Students
WHERE Semester BETWEEN 2 AND 4;