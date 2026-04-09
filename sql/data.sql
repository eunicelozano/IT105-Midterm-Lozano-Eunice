-- =============================================
-- SAMPLE DATA FOR STUDENT MANAGEMENT SYSTEM
-- =============================================

USE StudentSystem;

-- Disable foreign key checks
SET FOREIGN_KEY_CHECKS = 0;

-- Delete all existing data
DELETE FROM Enrollments;
DELETE FROM Courses;
DELETE FROM Students;

-- Reset auto-increment
ALTER TABLE Students AUTO_INCREMENT = 1;
ALTER TABLE Courses AUTO_INCREMENT = 1;
ALTER TABLE Enrollments AUTO_INCREMENT = 1;

-- Re-enable foreign key checks
SET FOREIGN_KEY_CHECKS = 1;

-- =============================================
-- INSERT STUDENTS (12 records)
-- =============================================

INSERT INTO Students (FirstName, LastName, Email, Phone, YearLevel, DateEnrolled) VALUES
('John Mark', 'Rivera', 'jmrivera@student.edu', '09123456001', 1, '2025-06-01'),
('Sarah Mae', 'Dizon', 'smdizon@student.edu', '09123456002', 2, '2024-06-01'),
('Christian', 'Luna', 'cluna@student.edu', '09123456003', 3, '2023-06-01'),
('Angela', 'Reyes', 'areyes@student.edu', '09123456004', 4, '2022-06-01'),
('Kevin', 'Garcia', 'kgarcia@student.edu', '09123456005', 1, '2025-06-01'),
('Mikaela', 'Torres', 'mtorres@student.edu', '09123456006', 2, '2024-06-01'),
('Patrick', 'Villanueva', 'pvillanueva@student.edu', '09123456007', 3, '2023-06-01'),
('Nicole', 'Aquino', 'naquino@student.edu', '09123456008', 4, '2022-06-01'),
('Ronald', 'Mendoza', 'rmendoza@student.edu', '09123456009', 1, '2025-06-01'),
('Jasmine', 'Cruz', 'jcruz@student.edu', '09123456010', 2, '2024-06-01'),
('Mark Lester', 'Fernandez', 'mlfernandez@student.edu', '09123456011', 3, '2023-06-01'),
('Princess', 'Gonzales', 'pgonzales@student.edu', '09123456012', 4, '2022-06-01');

-- =============================================
-- INSERT COURSES (12 records)
-- =============================================

INSERT INTO Courses (CourseCode, CourseName, Units, Instructor) VALUES
('CC101', 'Computer Programming 1', 3, 'Sir Mike Reyes'),
('CC102', 'Computer Programming 2', 3, 'Maam Joy Santos'),
('IT111', 'Database Management', 3, 'Sir Arvin Cruz'),
('IT112', 'Web Development', 3, 'Maam Leah Bernardo'),
('MATH111', 'College Algebra', 3, 'Sir Dennis Ramos'),
('MATH112', 'Calculus', 3, 'Maam Beth Lopez'),
('ENGL111', 'Purposive Communication', 3, 'Maam Tina Garcia'),
('PHYS111', 'Physics for Computing', 4, 'Sir Mark Soliman'),
('HIST111', 'Philippine History', 3, 'Sir Bobby Fernandez'),
('SOSC111', 'Understanding Society', 3, 'Maam Anne Dela Cruz'),
('NSTP111', 'CWTS', 3, 'Sir Jimmy Tan'),
('PE111', 'Physical Education 1', 2, 'Coach Ryan Uy');

-- =============================================
-- INSERT ENROLLMENTS (36 records)
-- =============================================

INSERT INTO Enrollments (StudentID, CourseID, EnrollmentDate, Grade) VALUES
(1, 1, '2025-06-10', 87.50),
(1, 3, '2025-06-10', 84.00),
(1, 5, '2025-06-10', 89.00),
(2, 2, '2024-06-10', 91.00),
(2, 4, '2024-06-10', 88.50),
(2, 6, '2024-06-10', 85.00),
(3, 3, '2023-06-10', 79.00),
(3, 7, '2023-06-10', 82.00),
(3, 8, '2023-06-10', 75.50),
(4, 4, '2022-06-10', 92.00),
(4, 9, '2022-06-10', 88.00),
(4, 10, '2022-06-10', 90.00),
(5, 1, '2025-06-10', 94.00),
(5, 2, '2025-06-10', 86.00),
(5, 11, '2025-06-10', 92.00),
(6, 2, '2024-06-10', 88.00),
(6, 5, '2024-06-10', 91.00),
(6, 12, '2024-06-10', 96.00),
(7, 3, '2023-06-10', 83.00),
(7, 6, '2023-06-10', 78.00),
(7, 7, '2023-06-10', 85.00),
(8, 4, '2022-06-10', 89.00),
(8, 8, '2022-06-10', 87.00),
(8, 9, '2022-06-10', 91.00),
(9, 1, '2025-06-10', 76.00),
(9, 10, '2025-06-10', 81.00),
(9, 11, '2025-06-10', 79.00),
(10, 2, '2024-06-10', 93.00),
(10, 3, '2024-06-10', 88.00),
(10, 12, '2024-06-10', 90.00),
(11, 5, '2023-06-10', 84.00),
(11, 6, '2023-06-10', 80.00),
(11, 7, '2023-06-10', 86.00),
(12, 8, '2022-06-10', 90.00),
(12, 9, '2022-06-10', 87.00),
(12, 10, '2022-06-10', 92.00);

-- =============================================
-- VERIFY DATA
-- =============================================

SELECT 'Students' AS TableName, COUNT(*) AS TotalRecords FROM Students
UNION ALL
SELECT 'Courses', COUNT(*) FROM Courses
UNION ALL
SELECT 'Enrollments', COUNT(*) FROM Enrollments;