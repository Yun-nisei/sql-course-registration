-- Student Course Registration System
-- Run schema.sql, then data.sql, then this file.
USE course_registration;

-- Q1. Display all students in alphabetical order (A to Z).
SELECT *
FROM Students
ORDER BY student_name ASC;

-- Q2. Display all courses with 4 or more credits.
SELECT *
FROM Courses
WHERE credits >= 4;

-- Q3. Find students whose names begin with A (LIKE).
SELECT *
FROM Students
WHERE student_name LIKE 'A%';

-- Q4. Show every enrollment with student name, course title, semester and grade.
SELECT s.student_name, c.course_title, e.semester, e.grade
FROM Enrollments AS e
JOIN Students AS s ON s.student_id = e.student_id
JOIN Courses AS c ON c.course_id = e.course_id
ORDER BY s.student_name, e.semester, c.course_title;

-- Q5. Show every course with its instructor and department.
SELECT c.course_code, c.course_title, i.instructor_name, d.department_name
FROM Courses AS c
JOIN Instructors AS i ON i.instructor_id = c.instructor_id
JOIN Departments AS d ON d.department_id = c.department_id
ORDER BY c.course_code;

-- Q6. Count students in every course, including courses with zero enrollments.
SELECT c.course_code, c.course_title, COUNT(e.student_id) AS student_count
FROM Courses AS c
LEFT JOIN Enrollments AS e ON e.course_id = c.course_id
GROUP BY c.course_id, c.course_code, c.course_title
ORDER BY c.course_code;

-- Q7. Show average grade for courses with at least 3 enrollment records.
SELECT c.course_code, c.course_title, AVG(e.grade) AS average_grade
FROM Courses AS c
JOIN Enrollments AS e ON e.course_id = c.course_id
GROUP BY c.course_id, c.course_code, c.course_title
HAVING COUNT(e.student_id) >= 3
ORDER BY average_grade DESC;

-- Q8. Find students taking more than 3 courses in Fall 2026.
SELECT s.student_id, s.student_name, COUNT(*) AS course_count
FROM Students AS s
JOIN Enrollments AS e ON e.student_id = s.student_id
WHERE e.semester = 'Fall 2026'
GROUP BY s.student_id, s.student_name
HAVING COUNT(*) > 3;

-- Q9. Find students whose average grade is above the overall average grade.
SELECT s.student_id, s.student_name, AVG(e.grade) AS student_average
FROM Students AS s
JOIN Enrollments AS e ON e.student_id = s.student_id
WHERE e.grade IS NOT NULL
GROUP BY s.student_id, s.student_name
HAVING AVG(e.grade) > (
    SELECT AVG(grade)
    FROM Enrollments
    WHERE grade IS NOT NULL
);

-- Q10. Show each student’s total credits in Fall 2026, highest first.
SELECT s.student_id, s.student_name,
       COALESCE(SUM(c.credits), 0) AS total_credits
FROM Students AS s
LEFT JOIN Enrollments AS e
    ON e.student_id = s.student_id
   AND e.semester = 'Fall 2026'
LEFT JOIN Courses AS c ON c.course_id = e.course_id
GROUP BY s.student_id, s.student_name
ORDER BY total_credits DESC, s.student_name;

-- Q11. Correct S101's grade in CS101 for Fall 2026.
UPDATE Enrollments
SET grade = 95
WHERE student_id = 'S101'
  AND course_id = 1
  AND semester = 'Fall 2026';

-- Q12. Delete S102's registration in CS205 for Fall 2026.
DELETE FROM Enrollments
WHERE student_id = 'S102'
  AND course_id = 2
  AND semester = 'Fall 2026';
