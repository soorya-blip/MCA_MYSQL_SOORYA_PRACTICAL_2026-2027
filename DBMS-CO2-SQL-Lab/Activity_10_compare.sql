/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Table Creation
Topic        : College Training and Placement Management System
Purpose      : Retrieving records using comparison operators
Author       : Soorya Sukumaran
Date         : 24-12-2026
--------------------------------------------------
*/

USE college_db;

#Display students whose CGPA is greater than 8.0

SELECT *
FROM Students
WHERE CGPA > 8.0;

#Display students whose CGPA is less than 6.0

SELECT *
FROM Students
WHERE CGPA < 6.0;

#Display students whose CGPA is equal to 8.5

SELECT *
FROM Students
WHERE CGPA = 8.5;

#Display students whose CGPA is not equal to 7.0

SELECT *
FROM Students
WHERE CGPA <> 7.0;

#Display students whose CGPA is greater than or equal to 7.0

SELECT *
FROM Students
WHERE CGPA >= 7.0;

#Display students whose CGPA is less than or equal to 6.5

SELECT *
FROM Students
WHERE CGPA <= 6.5;

#Display training programmes whose fees are greater than ₹5,000

SELECT *
FROM TrainingPrograms
WHERE Fee > 5000;

#Display registrations where the score is less than 50

SELECT *
FROM Registrations
WHERE Score < 50;