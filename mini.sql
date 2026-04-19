
CREATE DATABASE OnlineLearning;
USE OnlineLearning;

CREATE TABLE Student (
    student_id INT AUTO_INCREMENT PRIMARY KEY, 
    full_name VARCHAR(100) NOT NULL,         
    date_of_birth DATE,                    
    email VARCHAR(100) NOT NULL UNIQUE        
);
CREATE TABLE Instructor (
    instructor_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Course (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    description TEXT,
    total_sessions INT CHECK (total_sessions > 0), 
    instructor_id INT,

    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);
CREATE TABLE Enrollment (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);
CREATE TABLE Result (
    result_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    midterm_score FLOAT CHECK (midterm_score BETWEEN 0 AND 10),
    final_score FLOAT CHECK (final_score BETWEEN 0 AND 10),
    UNIQUE (student_id, course_id),

    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

INSERT INTO Student (full_name, date_of_birth, email) VALUES
('Nguyen Van A', '2003-01-01', 'a@gmail.com'),
('Tran Thi B', '2003-02-02', 'b@gmail.com'),
('Le Van C', '2003-03-03', 'c@gmail.com'),
('Pham Thi D', '2003-04-04', 'd@gmail.com'),
('Hoang Van E', '2003-05-05', 'e@gmail.com');

INSERT INTO Instructor (full_name, email) VALUES
('Dr Nguyen', 'nguyen@uni.com'),
('Dr Tran', 'tran@uni.com'),
('Dr Le', 'le@uni.com'),
('Dr Pham', 'pham@uni.com'),
('Dr Hoang', 'hoang@uni.com');

INSERT INTO Course (course_name, description, total_sessions, instructor_id) VALUES
('SQL Basics', 'Hoc SQL co ban', 20, 1),
('Web Dev', 'HTML CSS JS', 25, 2),
('Java Core', 'Lap trinh Java', 30, 3),
('Data Structures', 'Cau truc du lieu', 35, 4),
('AI Intro', 'Nhap mon AI', 15, 5);

INSERT INTO Enrollment (student_id, course_id, enrollment_date) VALUES
(1,1,'2024-01-01'),
(1,2,'2024-01-02'),
(2,1,'2024-01-03'),
(3,3,'2024-01-04'),
(4,4,'2024-01-05');

INSERT INTO Result (student_id, course_id, midterm_score, final_score) VALUES
(1,1,7.5,8.0),
(1,2,6.0,7.0),
(2,1,8.0,9.0),
(3,3,5.5,6.5),
(4,4,9.0,9.5);

UPDATE Student
SET email = 'newemail@gmail.com'
WHERE student_id = 1;

UPDATE Course
SET description = 'Khoa hoc SQL da cap nhat'
WHERE course_id = 1;

UPDATE Result
SET final_score = 9.5
WHERE student_id = 1 AND course_id = 1;

DELETE FROM Enrollment
WHERE student_id = 1 AND course_id = 2;
DELETE FROM Result
WHERE student_id = 1 AND course_id = 2;

SELECT * FROM Student;
SELECT * FROM Instructor;
SELECT * FROM Course;
SELECT 
    Student.full_name,
    Course.course_name,
    Enrollment.enrollment_date
FROM Enrollment
JOIN Student ON Enrollment.student_id = Student.student_id
JOIN Course ON Enrollment.course_id = Course.course_id;

SELECT 
    Student.full_name,
    Course.course_name,
    Result.midterm_score,
    Result.final_score
FROM Result
JOIN Student ON Result.student_id = Student.student_id
JOIN Course ON Result.course_id = Course.course_id;