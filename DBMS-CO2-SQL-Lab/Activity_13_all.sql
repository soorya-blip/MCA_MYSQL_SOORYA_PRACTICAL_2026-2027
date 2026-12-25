/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Table Creation
Topic        : College Training and Placement Management System
Purpose      : Retrieving records using ALL and subqueries
Author       : Soorya Sukumaran
Date         : 25-12-2026
--------------------------------------------------
*/

USE college_db;

#Display students whose CGPA is greater than ALL the CGPAs of students belonging to the BCA department

SELECT *
FROM Students
WHERE CGPA > ALL
(
    SELECT CGPA
    FROM Students
    WHERE Department = 'BCA'
);

#Display registrations whose score is greater than ALL the scores obtained by students in a specified training programme

SELECT *
FROM Registrations
WHERE Score > ALL
(
    SELECT Score
    FROM Registrations
    WHERE ProgramID = 202
    AND Score IS NOT NULL
);

#Display training programmes whose fees are greater than ALL the fees of programmes conducted by a particular trainer

SELECT *
FROM TrainingPrograms
WHERE Fee > ALL
(
    SELECT Fee
    FROM TrainingPrograms
    WHERE Trainer = 'John'
);