/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Table Creation
Topic        : College Training and Placement Management System
Purpose      : inserting records using a subquery
Author       : Soorya Sukumaran
Date         : 24-12-2026
--------------------------------------------------
use college_db;
#Insert eligible students

INSERT INTO ScholarshipStudents
(StudentID, StudentName, Department, CGPA)
SELECT StudentID, StudentName, Department, CGPA
FROM Students
WHERE CGPA >= 8.0;

#Display scholarship students

SELECT * FROM ScholarshipStudents;

#Update student CGPA

UPDATE Students
SET CGPA = 8.50
WHERE StudentID = 103;

#Insert newly eligible students

INSERT INTO ScholarshipStudents
(StudentID, StudentName, Department, CGPA)
SELECT StudentID, StudentName, Department, CGPA
FROM Students
WHERE CGPA >= 8.0
AND StudentID NOT IN
(
    SELECT StudentID
    FROM ScholarshipStudents
);

#Verify final records

SELECT * FROM ScholarshipStudents;