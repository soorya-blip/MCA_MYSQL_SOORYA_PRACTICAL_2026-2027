
/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Table Creation
Topic        : College Training and Placement Management System
Purpose      : Consolidated Challenge - Placement Officer's Report
Author       : Soorya Sukumaran
Date         : 25-12-2026
--------------------------------------------------
*/

USE college_db;


#1. Display all students belonging to MCA and MBA departments.
SELECT *
FROM Students
WHERE Department IN ('MCA', 'MBA');


#2. Identify students with CGPA above 8.0.
SELECT *
FROM Students
WHERE CGPA > 8.0;


#3. Identify students whose CGPA is higher than every student in the BCA department.
SELECT *
FROM Students
WHERE CGPA > ALL (
    SELECT CGPA
    FROM Students
    WHERE Department = 'BCA'
);


#4. Display students from Kottayam, Idukki and Ernakulam.
SELECT *
FROM Students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');


#5. Display students whose names start with 'A' and whose CGPA is above 7.0.
SELECT *
FROM Students
WHERE StudentName LIKE 'A%'
AND CGPA > 7.0;


#6. Display students whose CGPA is between 7.0 and 9.0, excluding students from Kottayam.
SELECT *
FROM Students
WHERE CGPA BETWEEN 7.0 AND 9.0
AND City <> 'Kottayam';


#7. Identify students who have completed their training and obtained scores above 75.
SELECT DISTINCT S.StudentID, S.StudentName, S.Department, S.CGPA
FROM Students S
JOIN Registrations R
ON S.StudentID = R.StudentID
WHERE R.Status = 'Completed'
AND R.Score > 75;


#8. Identify students who have not yet received their training scores.
SELECT *
FROM Registrations
WHERE Score IS NULL;


#9. Calculate the training fee after applying a 10% discount.
SELECT ProgramID, ProgramName, Fee,
       Fee * 0.10 AS Discount,
       Fee - (Fee * 0.10) AS DiscountedFee
FROM TrainingPrograms;


#10. Insert eligible students into the ScholarshipStudents table using a subquery.
INSERT INTO ScholarshipStudents (StudentID, StudentName, Department, CGPA)
SELECT StudentID, StudentName, Department, CGPA
FROM Students
WHERE CGPA >= 8.0
AND NOT EXISTS (
    SELECT 1
    FROM ScholarshipStudents
    WHERE ScholarshipStudents.StudentID = Students.StudentID
);


#11. Update the status of selected registrations.
UPDATE Registrations
SET Status = 'Completed'
WHERE Status = 'Registered'
AND Score > 75;


#12. Delete cancelled registrations.
DELETE FROM Registrations
WHERE Status = 'Cancelled';


#13. Demonstrate a transaction using COMMIT.
START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 101;

COMMIT;


#14. Demonstrate another transaction using ROLLBACK.
START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 1000
WHERE ProgramID = 102;

ROLLBACK;
