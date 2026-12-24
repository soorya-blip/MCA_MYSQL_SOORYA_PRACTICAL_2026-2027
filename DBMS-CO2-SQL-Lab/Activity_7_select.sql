/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Table Creation
Topic        : College Training and Placement Management System
Purpose      : Retrieving records using SELECT statements
Author       : Soorya Sukumaran
Date         : 24-12-2026
--------------------------------------------------
*/

USE college_db;

#Display all records from the Students table

SELECT * FROM Students;

#Display all records from the TrainingPrograms table

SELECT * FROM TrainingPrograms;

#Display all records from the Registrations table

SELECT * FROM Registrations;

#Display only StudentName, Department and CGPA from the Students table

SELECT StudentName, Department, CGPA
FROM Students;

#Display only ProgramName and Fee from the TrainingPrograms table

SELECT ProgramName, Fee
FROM TrainingPrograms;

#Display StudentID, ProgramID and Status from the Registrations table

SELECT StudentID, ProgramID, Status
FROM Registrations;

#Display student names and CGPAs using meaningful column aliases

SELECT
    StudentName AS 'Student Name',
    CGPA AS 'Student CGPA'
FROM Students;