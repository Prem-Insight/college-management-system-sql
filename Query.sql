USE college_management;

-- Create Add new details 
-- INSERT INTO students
-- (student_name, email, age, gender, department_id, admission_date)
-- VALUES
-- ('Mohit Agarwal', 'mohit@gmail.com', 21, 'Male', 1, '2025-08-15');

-- SELECT * FROM students;


-- UPDATE students
-- SET age=22
-- WHERE student_id =1 ;

-- DELETE FROM students
-- WHERE student_id =8 ;

-- Query 1: Display students belonging to Computer Science
-- SELECT * 
-- FROM students
-- WHERE department_id ='computer science';

-- Query 2: Students older than 20
-- SELECT * 
-- FROM students
-- WHERE age>20;

-- Query 3: Display students in alphabetical order
-- SELECT *
-- FROM students
-- ORDER BY student_name ASC

-- Query 4: Display the top three students by age
-- SELECT *
-- FROM students
-- ORDER BY age DESC
-- LIMIT 3;

-- Query 5: Count total students
--  SELECT COUNT(*) AS total_students
--  FROM students

-- Query 6: Average examination marks
-- SELECT AVG(marks) AS average_marks
-- FROM exam_results;

-- Query 7: Highest and lowest marks
-- SELECT 
--  MAX(marks) AS highest_marks,
--  MIN(marks) AS lowest_marks
-- FROM exam_results;

-- Query 8: Count students in each department
-- SELECT department_id,COUNT(*) FROM students
-- GROUP BY department_id;

-- SELECT 
--   d.dept_name,
--   COUNT(s.student_name)
-- FROM departments d
-- LEFT JOIN students s 
-- ON d.dept_id = s.dept_id
-- GROUP BY d.dept_id , d.dept_name;  

-- Query 9: Students who scored more than 80
-- SELECT s.student_name,
--        e.marks
-- FROM students s 
-- LEFT JOIN exam_results e
-- ON s.student_id = e.student_id
-- WHERE marks > 80

-- Query 10: Display student names with their courses
-- SELECT 
--      s.student_name,
--      c.course_name,
--      e.enrollment_id
-- FROM students s
-- INNER JOIN enrollments e
-- ON 	s.student_id = e.student_id
-- INNER JOIN courses c
-- ON e.course_id = c.course_id   

-- Query 11: Display students with their department and teacher
-- SELECT 
--       d.dept_name,
--       t.teacher_name,
-- 	  s.student_name
-- FROM students s 
-- INNER JOIN departments d 
-- ON s.dept_id= d.dept_id
-- LEFT JOIN teachers t
-- ON d.dept_id= t.dept_id

-- Query 12: Find students scoring above average
SELECT student_name
FROM students
WHERE marks IN(
		SELECT AVG(marks)
        FROM exam_results
        );
       

