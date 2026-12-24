/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Table Creation
Topic        : College Training and Placement Management System
Purpose      : Performing calculations using arithmetic operators
Author       : Soorya Sukumaran
Date         : 24-12-2026
--------------------------------------------------
*/

USE college_db;

#Display programme fee with an additional ₹500 administrative charge

SELECT
    ProgramName,
    Fee,
    Fee + 500 AS 'Fee With Administrative Charge'
FROM TrainingPrograms;

#Display programme fee after a 10% increase

SELECT
    ProgramName,
    Fee,
    Fee + (Fee * 0.10) AS 'Fee After 10% Increase'
FROM TrainingPrograms;

#Display programme fee after providing a 15% discount

SELECT
    ProgramName,
    Fee,
    Fee - (Fee * 0.15) AS 'Fee After 15% Discount'
FROM TrainingPrograms;

#Display CGPA multiplied by 10 as a percentage-equivalent indicator

SELECT
    StudentName,
    CGPA,
    CGPA * 10 AS 'Percentage Equivalent'
FROM Students;

#Display each student's CGPA and its difference from 8.0

SELECT
    StudentName,
    CGPA,
    CGPA - 8.0 AS 'Difference From 8.0'
FROM Students;

#Display registration score increased by 5 bonus marks

SELECT
    RegistrationID,
    Score,
    Score + 5 AS 'Score With Bonus'
FROM Registrations;

#Display remaining fee after deducting a ₹1,000 advance payment

SELECT
    ProgramName,
    Fee,
    Fee - 1000 AS 'Remaining Fee'
FROM TrainingPrograms;