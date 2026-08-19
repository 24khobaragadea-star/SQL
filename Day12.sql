SELECT student_name, course_name
FROM students s
LEFT JOIN courses c
ON s.course_id = c.course_id;

SELECT course_name, student_name
FROM courses c
LEFT JOIN students s
ON s.course_id = c.course_id;

SELECT course_name
FROM courses c
LEFT JOIN students s
ON s.course_id = c.course_id
WHERE s.student_id IS NULL;