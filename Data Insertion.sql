USE college_management;

INSERT INTO departments (dept_name)VALUES
('Computer Science'),
('Management'),
('Mechanical Engineering'),
('Electronics');

INSERT INTO students 
(student_name, email, age, gender, department_id, admission_date)
VALUES
('Rahul Sharma', 'rahul@gmail.com', 20, 'Male', 1, '2025-07-10'),
('Priya Verma', 'priya@gmail.com', 21, 'Female', 1, '2025-07-12'),
('Aman Gupta', 'aman@gmail.com', 19, 'Male', 2, '2025-07-15'),
('Neha Singh', 'neha@gmail.com', 22, 'Female', 3, '2025-07-18'),
('Rohit Kumar', 'rohit@gmail.com', 20, 'Male', 2, '2025-07-20'),
('Simran Kaur', 'simran@gmail.com', 21, 'Female', 4, '2025-07-22'),
('Karan Mehta', 'karan@gmail.com', 23, 'Male', 1, '2025-07-25'),
('Anjali Jain', 'anjali@gmail.com', 20, 'Female', 3, '2025-07-28');

INSERT INTO teachers
(teacher_name, email, salary, dept_id)
VALUES
('Amit Sharma', 'amit@college.com', 55000, 1),
('Neha Joshi', 'neha.j@college.com', 60000, 2),
('Vikas Singh', 'vikas@college.com', 52000, 3),
('Pooja Mehta', 'pooja@college.com', 58000, 4);


INSERT INTO courses
(course_name, course_fee, dept_id, teacher_id)
VALUES
('Java Programming', 12000, 1, 1),
('Python Programming', 10000, 1, 1),
('Business Management', 15000, 2, 2),
('Mechanical Design', 14000, 3, 3),
('Electronics Fundamentals', 11000, 4, 4);

INSERT INTO enrollments
(student_id, course_id, enrollment_date)
VALUES
(1, 1, '2025-08-01'),
(1, 2, '2025-08-02'),
(2, 1, '2025-08-03'),
(2, 2, '2025-08-04'),
(3, 3, '2025-08-05'),
(4, 4, '2025-08-06'),
(5, 3, '2025-08-07'),
(6, 5, '2025-08-08'),
(7, 1, '2025-08-09'),
(8, 4, '2025-08-10');


INSERT INTO attendences (student_id, course_id, attendence_date, status) VALUES
(1, 1, '2025-09-01', 'Present_id'),
(1, 1, '2025-09-02', 'Present_id'),
(1, 1, '2025-09-03', 'absent'),
(2, 1, '2025-09-01', 'Present_id'),
(2, 1, '2025-09-02', 'absent'),
(3, 3, '2025-09-01', 'Present_id'),
(3, 3, '2025-09-02', 'Present_id'),
(4, 4, '2025-09-01', 'Late'),
(5, 3, '2025-09-01', 'Present_id'),
(6, 5, '2025-09-01', 'absent'),
(7, 1, '2025-09-01', 'Present_id'),
(8, 4, '2025-09-01', 'Present_id');



INSERT INTO exam_results
(student_id, course_id, marks, exam_date)
VALUES
(1, 1, 85, '2025-10-10'),
(1, 2, 92, '2025-10-11'),
(2, 1, 78, '2025-10-10'),
(2, 2, 88, '2025-10-11'),
(3, 3, 76, '2025-10-12'),
(4, 4, 91, '2025-10-13'),
(5, 3, 69, '2025-10-12'),
(6, 5, 82, '2025-10-14'),
(7, 1, 95, '2025-10-10'),
(8, 4, 73, '2025-10-13');

SELECT * FROM departments;
SELECT * FROM students;
SELECT * FROM teachers;
SELECT * FROM courses;
SELECT * FROM enrollments;
SELECT * FROM attendences;
SELECT * FROM exam_results;