-- =============================================
-- STUDENT MANAGEMENT SYSTEM
-- Midterm Project - IT105
-- Student: Eunice Lozano
-- =============================================

-- Create and use database
CREATE DATABASE StudentSystem;
USE StudentSystem;

-- Table 1: Students
CREATE TABLE Students (
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(15),
    YearLevel INT,
    DateEnrolled DATE
);

-- Table 2: Courses  
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY AUTO_INCREMENT,
    CourseCode VARCHAR(20) NOT NULL,
    CourseName VARCHAR(100) NOT NULL,
    Units INT,
    Instructor VARCHAR(100)
);

-- Table 3: Enrollments
CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    Grade DECIMAL(5,2),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

-- Show all tables
SHOW TABLES;