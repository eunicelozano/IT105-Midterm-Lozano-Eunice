-- =============================================
-- SQL OPERATIONS FOR STUDENT MANAGEMENT SYSTEM
-- Student: Eunice Lozano
-- Date: April 10, 2026
-- =============================================

USE StudentSystem;

-- =============================================
-- 1. SELECT STATEMENTS
-- =============================================

-- Select all students
SELECT * FROM Students;

-- Select all courses
SELECT * FROM Courses;

-- Select all enrollments
SELECT * FROM Enrollments;

-- Select specific columns (Student names and emails)
SELECT StudentID, FirstName, LastName, Email FROM Students;

-- Select with condition (Year 1 students only)
SELECT * FROM Students WHERE YearLevel = 1;

-- Select with sorting (Alphabetical by last name)
SELECT * FROM Students ORDER BY LastName ASC;

-- Select with LIMIT (Top 5 students)
SELECT * FROM Students LIMIT 5;

-- =============================================
-- 2. INSERT STATEMENTS
-- =============================================

-- Insert a new student
INSERT INTO Students (FirstName, LastName, Email, Phone, YearLevel, DateEnrolled) 
VALUES ('Paolo', 'Santos', 'paolo.santos@student.edu', '09123456799', 1, CURDATE());

-- Insert a new course
INSERT INTO Courses (CourseCode, CourseName, Units, Instructor) 
VALUES ('IT211', 'System Analysis', 3, 'Sir Paolo Gomez');

-- Insert enrollment for new student (StudentID 13, CourseID 13)
INSERT INTO Enrollments (StudentID, CourseID, EnrollmentDate, Grade) 
VALUES (13, 13, CURDATE(), 0);

-- =============================================
-- 3. UPDATE STATEMENTS
-- =============================================

-- Update a student's phone number
UPDATE Students 
SET Phone = '09123456999' 
WHERE StudentID = 1;

-- Update a student's year level (promote to next year)
UPDATE Students 
SET YearLevel = YearLevel + 1 
WHERE StudentID = 5;

-- Update a student's grade
UPDATE Enrollments 
SET Grade = 90.00 
WHERE StudentID = 3 AND CourseID = 7;

-- Update course instructor
UPDATE Courses 
SET Instructor = 'Maam Michelle Reyes' 
WHERE CourseCode = 'IT111';

-- =============================================
-- 4. DELETE STATEMENTS
-- =============================================

-- Delete a specific enrollment
DELETE FROM Enrollments 
WHERE StudentID = 13 AND CourseID = 13;

-- Delete a student (will also delete enrollments due to CASCADE)
DELETE FROM Students 
WHERE StudentID = 13;

-- Delete enrollments with failing grade (below 75)
DELETE FROM Enrollments 
WHERE Grade < 75;

-- =============================================
-- 5. JOIN STATEMENTS
-- =============================================

-- INNER JOIN: Get all enrollments with student names
SELECT e.EnrollmentID, s.FirstName, s.LastName, e.CourseID, e.EnrollmentDate, e.Grade
FROM Enrollments e
INNER JOIN Students s ON e.StudentID = s.StudentID;

-- JOIN with Courses: Show student enrollments with course names
SELECT s.FirstName, s.LastName, c.CourseCode, c.CourseName, e.Grade
FROM Enrollments e
JOIN Students s ON e.StudentID = s.StudentID
JOIN Courses c ON e.CourseID = c.CourseID;

-- LEFT JOIN: Show all students even if not enrolled
SELECT s.StudentID, s.FirstName, s.LastName, e.CourseID, e.Grade
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID = e.StudentID;

-- Show students and their courses with grades (formatted)
SELECT 
    CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
    c.CourseCode,
    c.CourseName,
    e.Grade,
    CASE 
        WHEN e.Grade >= 90 THEN 'A'
        WHEN e.Grade >= 80 THEN 'B'
        WHEN e.Grade >= 70 THEN 'C'
        ELSE 'D/F'
    END AS LetterGrade
FROM Enrollments e
JOIN Students s ON e.StudentID = s.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
ORDER BY e.Grade DESC;

-- =============================================
-- 6. SUBQUERY STATEMENTS
-- =============================================

-- Subquery in WHERE: Find students with grade higher than average
SELECT s.FirstName, s.LastName, e.Grade
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
WHERE e.Grade > (SELECT AVG(Grade) FROM Enrollments);

-- Subquery in WHERE: Find students enrolled in specific course
SELECT FirstName, LastName
FROM Students
WHERE StudentID IN (
    SELECT StudentID 
    FROM Enrollments 
    WHERE CourseID = (SELECT CourseID FROM Courses WHERE CourseCode = 'IT111')
);

-- Subquery in SELECT: Show each course with number of enrolled students
SELECT 
    c.CourseCode,
    c.CourseName,
    (SELECT COUNT(*) FROM Enrollments e WHERE e.CourseID = c.CourseID) AS EnrolledStudents
FROM Courses c;

-- Subquery in WHERE: Find students with perfect attendance (no grades below 85)
SELECT s.FirstName, s.LastName
FROM Students s
WHERE NOT EXISTS (
    SELECT 1 FROM Enrollments e 
    WHERE e.StudentID = s.StudentID AND e.Grade < 85
);

-- Subquery with aggregate: Find courses with enrollment above average
SELECT c.CourseCode, c.CourseName, COUNT(e.StudentID) AS TotalEnrolled
FROM Courses c
JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY c.CourseID
HAVING COUNT(e.StudentID) > (SELECT AVG(course_count) 
    FROM (SELECT COUNT(*) AS course_count FROM Enrollments GROUP BY CourseID) AS avg_table);

-- =============================================
-- 7. ADVANCED QUERIES (Bonus)
-- =============================================

-- Get student GPA summary
SELECT 
    s.StudentID,
    CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
    ROUND(AVG(e.Grade), 2) AS AverageGrade,
    COUNT(e.CourseID) AS TotalCourses
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
GROUP BY s.StudentID
ORDER BY AverageGrade DESC;

-- Find top performing student
SELECT 
    CONCAT(s.FirstName, ' ', s.LastName) AS TopStudent,
    ROUND(AVG(e.Grade), 2) AS AverageGrade
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
GROUP BY s.StudentID
ORDER BY AverageGrade DESC
LIMIT 1;

-- Count students per year level
SELECT YearLevel, COUNT(*) AS NumberOfStudents
FROM Students
GROUP BY YearLevel;

-- =============================================
-- 8. CLEANUP (Remove test data if needed)
-- =============================================

-- Note: Uncomment these if you want to remove test data
-- DELETE FROM Enrollments WHERE StudentID = 13;
-- DELETE FROM Students WHERE StudentID = 13;
-- DELETE FROM Courses WHERE CourseCode = 'IT211';