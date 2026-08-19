SELECT course_name, COUNT(student_id) AS total_student
FROM courses c
LEFT JOIN students s ON s.course_id = c.course_id
GROUP BY c.course_name
ORDER BY total_student DESC
LIMIT 1;


SELECT course_name, COUNT(student_id) AS total_student
FROM students s
LEFT JOIN courses c ON s.course_id = c.course_id
GROUP BY c.course_name
HAVING total_count >= 1
ORDER BY total_student DESC;


SELECT course_name, COUNT(student_id) AS total_student
FROM courses c
LEFT JOIN students s ON s.course_id = c.course_id
GROUP BY c.course_name
HAVING COUNT(student_id) >= 1
ORDER BY total_student DESC;


SELECT course_name, COUNT(student_id) AS total_student
FROM courses c
LEFT JOIN students s ON s.course_id = c.course_id
GROUP BY c.course_name
HAVING total_student >= 1
ORDER BY total_student DESC;