-- 1. Display student name and course name

SELECT student_name, course_name
FROM students s
JOIN courses c
ON s.course_id = c.course_id;


-- 2. Count students in each course

SELECT course_name,
       COUNT(student_id) AS total_student
FROM students s
JOIN courses c
ON s.course_id = c.course_id
GROUP BY c.course_name;


-- 3. Display courses having more than 1 student

SELECT course_name,
       COUNT(student_id) AS total_student
FROM students s
JOIN courses c
ON s.course_id = c.course_id
GROUP BY c.course_name
HAVING total_student > 1;


-- 4. Display courses in descending order of student count

SELECT course_name,
       COUNT(student_id) AS total_student
FROM students s
JOIN courses c
ON s.course_id = c.course_id
GROUP BY course_name
ORDER BY total_student DESC;


-- 5. Display the course with the highest number of students

SELECT course_name,
       COUNT(student_id) AS total_student
FROM students s
JOIN courses c
ON s.course_id = c.course_id
GROUP BY course_name
ORDER BY total_student DESC
LIMIT 1;


-- 6. Display students enrolled in the SQL course

SELECT student_name
FROM students s
JOIN courses c
ON s.course_id = c.course_id
WHERE course_name = 'SQL';


-- 7. Display students enrolled in the Python course

SELECT student_name
FROM students s
JOIN courses c
ON s.course_id = c.course_id
WHERE course_name = 'Python';