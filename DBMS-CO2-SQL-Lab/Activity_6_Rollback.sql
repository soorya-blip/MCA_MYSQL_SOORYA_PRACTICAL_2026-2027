/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Table Creation
Topic        : College Training and Placement Management System
Purpose      : Transaction management using ROLLBACK
Author       : Soorya Sukumaran
Date         : 24-12-2026
--------------------------------------------------
*/

USE college_db;

#Display the current fee of a training programme

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 202;

#Start a transaction

START TRANSACTION;

#Update the fee to an incorrect amount

UPDATE TrainingPrograms
SET Fee = 10000
WHERE ProgramID = 202;

#Display the modified fee

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 202;

#Undo the incorrect update

ROLLBACK;

#Verify that the original fee has been restored

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 202;

#Start another transaction

START TRANSACTION;

#Perform another update

UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 202;

#Verify the updated fee

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 202;

#Permanently save the changes

COMMIT;

#Final verification

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 202;