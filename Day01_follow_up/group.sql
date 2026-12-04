USE college_db;
SELECT department_id, COUNT(*) AS total_students
FROM student
GROUP BY department_id;