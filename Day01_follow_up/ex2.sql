Use college_db;
UPDATE course
SET course_fee = course_fee * 1.10
WHERE course_id > 0;
SELECT * FROM course;