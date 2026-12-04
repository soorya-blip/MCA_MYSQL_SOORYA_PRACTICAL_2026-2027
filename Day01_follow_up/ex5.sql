USE college_db;
ALTER TABLE student
ADD COLUMN phone_number VARCHAR(15);
SELECT * FROM student;