
/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Table Creation
Topic        : College Training and Placement Management System
Purpose      : Retrieving records using OR operator
Author       : Soorya Sukumaran
Date         : 25-12-2026
--------------------------------------------------
*/

USE college_db;

#1. Display students belonging to either MCA or MBA department.
SELECT *
FROM Students
WHERE Department = 'MCA' OR Department = 'MBA';


#2. Display students who are from either Kottayam or Idukki.
SELECT *
FROM Students
WHERE City = 'Kottayam' OR City = 'Idukki';


#3. Display students whose CGPA is greater than 8.5 or whose semester is 4.
SELECT *
FROM Students
WHERE CGPA > 8.5 OR Semester = 4;


#4. Display registrations whose status is either Registered or Completed.
SELECT *
FROM Registrations
WHERE Status = 'Registered' OR Status = 'Completed';
