
USE StudentManagement;

-- 1. Display all students
SELECT * FROM Students;

-- 2. Display all courses
SELECT * FROM Courses;

-- 3. Display student marks with course names (JOIN)
SELECT
    Students.student_name,
    Courses.course_name,
    Marks.marks
FROM Students
INNER JOIN Marks
    ON Students.student_id = Marks.student_id
INNER JOIN Courses
    ON Marks.course_id = Courses.course_id;

-- 4. Calculate average marks of each student
SELECT
    Students.student_name,
    AVG(Marks.marks) AS average_marks
FROM Students
JOIN Marks
    ON Students.student_id = Marks.student_id
GROUP BY Students.student_id, Students.student_name;

-- 5. Find students scoring above 85
SELECT
    Students.student_name,
    Courses.course_name,
    Marks.marks
FROM Students
JOIN Marks ON Students.student_id = Marks.student_id
JOIN Courses ON Marks.course_id = Courses.course_id
WHERE Marks.marks > 85
ORDER BY Marks.marks DESC;

-- 6. Find highest marks for each student
SELECT
    Students.student_name,
    MAX(Marks.marks) AS highest_marks
FROM Students
JOIN Marks ON Students.student_id = Marks.student_id
GROUP BY Students.student_id, Students.student_name
ORDER BY highest_marks DESC;

-- 7. Find students with marks above overall average
SELECT DISTINCT Students.student_name
FROM Students
JOIN Marks ON Students.student_id = Marks.student_id
WHERE Marks.marks > (SELECT AVG(marks) FROM Marks);

-- 8. Find departments with more than one student
SELECT department, COUNT(*) AS total_students
FROM Students
GROUP BY department
HAVING COUNT(*) > 1;

-- 9. Update student year
UPDATE Students
SET year_of_study = 4
WHERE student_id = 1;

-- 10. Verify updated student record
SELECT * FROM Students WHERE student_id = 1;
