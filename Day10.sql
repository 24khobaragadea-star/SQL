-- 1. Count students in each course
SELECT c.course_name, COUNT(*) AS student_count
FROM student s
JOIN courses c
ON s.course_id = c.course_id
GROUP BY c.course_name;


-- 2. Find courses having more than 1 student
SELECT c.course_name,
       COUNT(s.student_id) AS student_count
FROM students s
JOIN courses c
ON s.course_id = c.course_id
GROUP BY c.course_name
HAVING COUNT(s.student_id) > 1;


-- 3. Find courses where average marks are greater than 70
-- (Practice question for tomorrow)
SELECT c.course_name,
       AVG(s.marks) AS avg_marks
FROM students s
JOIN courses c
ON s.course_id = c.course_id
GROUP BY c.course_name
HAVING AVG(s.marks) > 70;