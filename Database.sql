CREATE DATABASE college_management;
USE college_management;

CREATE TABLE departments(
dept_id INT PRIMARY KEY AUTO_INCREMENT,
dept_name VARCHAR(100)
);

CREATE TABLE students(
student_id INT PRIMARY KEY AUTO_INCREMENT,
student_name VARCHAR(100),
email VARCHAR(100),
age INT,
gender VARCHAR(100),
department_id INT,
admission_date DATE,
dept_id INT,
FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE teachers(
teacher_id INT PRIMARY KEY AUTO_INCREMENT,
teacher_name VARCHAR(100),
email VARCHAR(100),
salary DECIMAL(10,2),
dept_id INT,
FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE courses(
course_id INT PRIMARY KEY AUTO_INCREMENT,
course_name VARCHAR(100) NOT NULL,
course_fee DECIMAL(10,2),
dept_id INT,
teacher_id INT,
FOREIGN KEY (dept_id) REFERENCES departments(dept_id),
FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id) 
);


CREATE TABLE enrollments(
enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
student_id INT,
course_id INT,
enrollment_date DATE,
FOREIGN KEY (student_id) REFERENCES students(student_id),
FOREIGN KEY (course_id) REFERENCES courses(course_id),
UNIQUE(student_id,course_id)
);

CREATE TABLE attendences(
attendence_id INT PRIMARY KEY AUTO_INCREMENT,
student_id INT,
course_id INT,
attendence_date DATE,
status ENUM('Present_id','absent','Late'),
FOREIGN KEY (student_id) REFERENCES students(student_id),
FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

CREATE TABLE exam_results(
result_id INT PRIMARY KEY  AUTO_INCREMENT,
student_id INT,
course_id INT,
marks DECIMAL(10,2),
exam_date DATE,
FOREIGN KEY (student_id) REFERENCES students(student_id),
FOREIGN KEY (course_id) REFERENCES courses(course_id),
UNIQUE(student_id,course_id)
);

SHOW TABLES;