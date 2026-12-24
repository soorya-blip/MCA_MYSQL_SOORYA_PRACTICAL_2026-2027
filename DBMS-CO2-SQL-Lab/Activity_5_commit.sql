/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Table Creation
Topic        : College Training and Placement Management System
Purpose      : Transaction management using COMMIT
Author       : Soorya Sukumaran
Date         : 24-12-2026
--------------------------------------------------
*/

USE college_db;

#Display the existing fee of a selected training programme

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 201;

#Start a transaction

START TRANSACTION;

#Increase the programme fee by 500

UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 201;

#Verify the updated fee

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 201;

#Permanently save the changes

COMMIT;

#Verify that the updated fee remains available

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 201;