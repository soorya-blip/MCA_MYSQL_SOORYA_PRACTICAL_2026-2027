/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Table Creation
Topic        : College Training and Placement Management System
Purpose      : Creating  and inserting tables required for CO2
Author       : Soorya Sukumaran
Date         : 14-12-2026
--------------------------------------------------
use college_db;
#Create Students table

CREATE TABLE  IF NOT EXISTS Students 
(
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50) NOT NULL,
    Gender VARCHAR(10),
    Department VARCHAR(20),
    Semester INT,
    CGPA DECIMAL(3,2),
    City VARCHAR(50)
) ENGINE=InnoDB;

#Create TrainingPrograms table
CREATE TABLE TrainingPrograms
(
    ProgramID INT PRIMARY KEY,
    ProgramName VARCHAR(100) NOT NULL,
    Trainer VARCHAR(50),
    Fee DECIMAL(10,2),
    Duration VARCHAR(30)
) ENGINE=InnoDB;

#Create Registrations table
CREATE TABLE Registrations
(
    RegistrationID INT PRIMARY KEY,
    StudentID INT,
    ProgramID INT,
    RegistrationDate DATE,
    Status VARCHAR(20),
    Score INT NULL,

    FOREIGN KEY (StudentID)
    REFERENCES Students(StudentID),

    FOREIGN KEY (ProgramID)
    REFERENCES TrainingPrograms(ProgramID)
) ENGINE=InnoDB;

#Create ScholarshipStudents table
CREATE TABLE ScholarshipStudents
(
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50),
    Department VARCHAR(20),
    CGPA DECIMAL(3,2),

    FOREIGN KEY (StudentID)
    REFERENCES Students(StudentID)
) ENGINE=InnoDB;

# Verify all four tables
SHOW TABLES;
DESC Students;

DESC TrainingPrograms;

DESC Registrations;

DESC ScholarshipStudents;

#Insert student records
INSERT INTO Students
(StudentID, StudentName, Gender, Department,
 Semester, CGPA, City)
VALUES
(101, 'Anjali', 'Female', 'MCA', 2, 8.50, 'Kottayam'),
(102, 'Arun', 'Male', 'MBA', 3, 7.80, 'Idukki'),
(103, 'Amal', 'Male', 'BCA', 4, 6.50, 'Ernakulam'),
(104, 'Anu', 'Female', 'MCA', 2, 9.00, 'Kottayam'),
(105, 'Rahul', 'Male', 'BBA', 3, 7.00, 'Kochi'),
(106, 'Meera', 'Female', 'MBA', 4, 8.20, 'Idukki'),
(107, 'Akhil', 'Male', 'BCA', 2, 5.80, 'Thrissur'),
(108, 'Sneha', 'Female', 'MCA', 3, 8.70, 'Ernakulam'),
(109, 'Arathi', 'Female', 'BBA', 4, 7.50, 'Kottayam'),
(110, 'Nikhil', 'Male', 'BCA', 2, 6.80, 'Idukki');

SELECT * FROM Students;
# Insert training programme records
INSERT INTO TrainingPrograms
(ProgramID, ProgramName, Trainer, Fee, Duration)
VALUES
(201, 'Java Programming', 'John', 5000, '30 Days'),
(202, 'Python Programming', 'Anu', 6000, '45 Days'),
(203, 'Web Development', 'Rahul', 4500, '30 Days'),
(204, 'Data Science', 'John', 8000, '60 Days');

SELECT * FROM TrainingPrograms;

#3.3 Insert registration records
INSERT INTO Registrations
(RegistrationID, StudentID, ProgramID,
 RegistrationDate, Status, Score)
VALUES
(301, 101, 201, '2026-01-10', 'Registered', 75),
(302, 102, 202, '2026-01-11', 'Completed', 85),
(303, 103, 203, '2026-01-12', 'Cancelled', NULL),
(304, 104, 201, '2026-01-13', 'Completed', 90),
(305, 105, 204, '2026-01-14', 'Registered', 65),
(306, 106, 202, '2026-01-15', 'Completed', 80),
(307, 107, 203, '2026-01-16', 'Cancelled', NULL),
(308, 108, 204, '2026-01-17', 'Registered', 88),
(309, 109, 201, '2026-01-18', 'Completed', 72),
(310, 110, 202, '2026-01-19', 'Registered', 55),
(311, 101, 203, '2026-01-20', 'Completed', 95),
(312, 104, 204, '2026-01-21', 'Registered', 78);

SELECT * FROM Registrations;


