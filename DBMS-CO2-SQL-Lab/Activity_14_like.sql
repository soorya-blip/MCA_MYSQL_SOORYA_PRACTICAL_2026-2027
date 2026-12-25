/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Table Creation
Topic        : College Training and Placement Management System
Purpose      : Searching records using LIKE operator
Author       : Soorya Sukumaran
Date         : 25-12-2026
--------------------------------------------------
*/

USE college_db;

#Display students whose names begin with the letter 'A'

SELECT *
FROM Students
WHERE StudentName LIKE 'A%';

#Display students whose names end with the letter 'a'

SELECT *
FROM Students
WHERE StudentName LIKE '%a';

#Display students whose names contain the letter sequence 'an'

SELECT *
FROM Students
WHERE StudentName LIKE '%an%';

#Display students whose names have 'a' as the second character

SELECT *
FROM Students
WHERE StudentName LIKE '_a%';

#Display training programmes whose names contain the word 'Java'

SELECT *
FROM TrainingPrograms
WHERE ProgramName LIKE '%Java%';

#Display students whose names contain exactly five characters

SELECT *
FROM Students
WHERE StudentName LIKE '_____';