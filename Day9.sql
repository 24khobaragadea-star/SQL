-- ============================================
-- DAY 6 / SQL PRACTICE
-- TOPIC: ALIASES (AS) + INNER JOIN
-- ============================================


-- 1. Find total salary of each department
-- Alias: total_salary
SELECT department, SUM(salary) AS total_salary
FROM company
GROUP BY department
HAVING total_salary > 50000
ORDER BY total_salary DESC;


-- 2. Find average salary of each department
-- Alias: avg_salary
SELECT department, AVG(salary) AS avg_salary
FROM company
GROUP BY department
HAVING avg_salary > 40000
ORDER BY avg_salary DESC;


-- 3. Find minimum salary of each department
-- Alias: min_salary
SELECT department, MIN(salary) AS min_salary
FROM company
GROUP BY department
HAVING min_salary > 30000
ORDER BY min_salary DESC;


-- 4. Find total salary of each department
-- Sort departments from highest total salary to lowest
SELECT department, SUM(salary) AS total_salary
FROM company
GROUP BY department
ORDER BY total_salary DESC;


-- 5. Find the department with the highest total salary
-- LIMIT 1 gives only the top result
SELECT department, SUM(salary) AS total_salary
FROM company
GROUP BY department
ORDER BY total_salary DESC
LIMIT 1;


-- ============================================
-- INNER JOIN PRACTICE
-- Tables:
-- students
-- courses
-- ============================================


-- 6. Display student name and course name
SELECT s.student_name, c.course_name
FROM students s
JOIN courses c
ON s.course_id = c.course_id;


-- 7. Find students enrolled in Python
SELECT s.student_name, c.course_name
FROM students s
JOIN courses c
ON s.course_id = c.course_id
WHERE c.course_name = 'Python';


-- 8. Find students enrolled in SQL
SELECT s.student_name, c.course_name
FROM students s
JOIN courses c
ON s.course_id = c.course_id
WHERE c.course_name = 'SQL';


-- 9. Find students who are NOT enrolled in Python
SELECT s.student_name, c.course_name
FROM students s
JOIN courses c
ON s.course_id = c.course_id
WHERE c.course_name != 'Python';