USE college_db;
ALTER TABLE student
MODIFY COLUMN student_name VARCHAR(100);
DESCRIBE student;