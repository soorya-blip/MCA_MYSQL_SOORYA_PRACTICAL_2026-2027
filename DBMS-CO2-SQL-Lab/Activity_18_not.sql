
/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Table Creation
Topic        : College Training and Placement Management System
Purpose      : Retrieving records using NOT operator
Author       : Soorya Sukumaran
Date         : 25-12-2026
--------------------------------------------------
*/

USE college_db;

#1. Display students who do not belong to the MCA department.
SELECT *
FROM Students
WHERE NOT Department = 'MCA';


#2. Display registrations whose status is not Cancelled.
SELECT *
FROM Registrations
WHERE NOT Status = 'Cancelled';


#3. Display students whose CGPA is not between 6.0 and 8.0.
SELECT *
FROM Students
WHERE NOT CGPA BETWEEN 6.0 AND 8.0;


#4. Display students who are neither from Kottayam nor Idukki.
SELECT *
FROM Students
WHERE NOT (City = 'Kottayam' OR City = 'Idukki');


#5. Display training programmes whose fee is not between 3000 and 8000.
SELECT *
FROM TrainingPrograms
WHERE NOT Fee BETWEEN 3000 AND 8000;
