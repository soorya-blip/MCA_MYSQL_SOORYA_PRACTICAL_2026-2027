/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Table Creation
Topic        : College Training and Placement Management System
Purpose      : Retrieving records using NULL conditions
Author       : Soorya Sukumaran
Date         : 25-12-2026
--------------------------------------------------
*/

USE college_db;

#Set City of a student to NULL for practice

UPDATE Students
SET City = NULL
WHERE StudentID = 110;

#Set Score of a registration to NULL for practice

UPDATE Registrations
SET Score = NULL
WHERE RegistrationID = 301;

#Display students whose City is NULL

SELECT *
FROM Students
WHERE City IS NULL;

#Display students whose City is NOT NULL

SELECT *
FROM Students
WHERE City IS NOT NULL;

#Display registrations whose Score is NULL

SELECT *
FROM Registrations
WHERE Score IS NULL;

#Display registrations whose Score is NOT NULL

SELECT *
FROM Registrations
WHERE Score IS NOT NULL;

#Display students whose CGPA is NULL, if such records exist

SELECT *
FROM Students
WHERE CGPA IS NULL;