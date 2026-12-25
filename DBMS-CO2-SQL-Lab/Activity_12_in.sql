/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Table Creation
Topic        : College Training and Placement Management System
Purpose      : Retrieving records using IN operator
Author       : Soorya Sukumaran
Date         : 25-12-2026
--------------------------------------------------
*/

USE college_db;

#Display students belonging to MCA, MBA or BCA departments

SELECT *
FROM Students
WHERE Department IN ('MCA', 'MBA', 'BCA');

#Display students from Kottayam, Idukki or Ernakulam

SELECT *
FROM Students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');

#Display registrations whose status is either Registered or Completed

SELECT *
FROM Registrations
WHERE Status IN ('Registered', 'Completed');

#Display training programmes conducted by either of two specified trainers

SELECT *
FROM TrainingPrograms
WHERE Trainer IN ('John', 'Anu');

#Display students belonging to Semester 2, 3 or 4

SELECT *
FROM Students
WHERE Semester IN (2, 3, 4);