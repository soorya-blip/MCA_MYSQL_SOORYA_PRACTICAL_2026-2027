USE college_db;
INSERT INTO course (course_name, course_code, course_duration, course_fee, course_status)
VALUES
('BSc Computer Science', 'CS101', 3, 45000.00, 'Active'),
('BCom', 'CM101', 3, 30000.00, 'Active'),
('BA English', 'EN101', 3, 25000.00, 'Inactive');
SELECT * FROM course;
DESCRIBE course;