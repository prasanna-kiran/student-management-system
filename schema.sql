
CREATE DATABASE IF NOT EXISTS StudentManagement;
USE StudentManagement;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    department VARCHAR(50),
    year_of_study INT
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100)
);

CREATE TABLE Marks (
    mark_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    marks INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

INSERT INTO Students VALUES
(1, 'Prasanna', 'Data Science', 3),
(2, 'Anjali', 'Computer Science', 3),
(3, 'Rahul', 'Data Science', 2),
(4, 'Sneha', 'Information Technology', 3),
(5, 'Kiran', 'Computer Science', 2);

INSERT INTO Courses VALUES
(101, 'Database Management'),
(102, 'Python Programming'),
(103, 'Data Structures');

INSERT INTO Marks VALUES
(1, 1, 101, 90),
(2, 1, 102, 85),
(3, 2, 101, 78),
(4, 2, 103, 88),
(5, 3, 102, 92),
(6, 4, 101, 75),
(7, 5, 103, 95);
