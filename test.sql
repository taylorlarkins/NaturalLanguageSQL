SELECT s.first_name
FROM Student AS s
JOIN Enrollment AS e ON s.student_id = e.student_id
WHERE e.course_code = 'MATH 334'