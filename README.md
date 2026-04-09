# Student Management System

**Student:** Eunice Lozano  
**Course:** IT105 - Information Management  
**Date:** April 10, 2026

---

## Project Title

Student Management System - A database system for managing student enrollment, courses, and grades.

---

## System Description

This Student Management System is a database designed to help schools manage their student records efficiently. The system tracks student information, course offerings, and student enrollments including their grades.

### Features:
- Store and manage student personal information
- Manage course details and instructors
- Track student enrollments and grades
- Generate student reports and grade summaries

---

## Tables Description

### 1. Students Table
| Column | Type | Description |
|--------|------|-------------|
| StudentID | INT | Primary Key, Auto-increment |
| FirstName | VARCHAR(50) | Student's first name |
| LastName | VARCHAR(50) | Student's last name |
| Email | VARCHAR(100) | Unique email address |
| Phone | VARCHAR(15) | Contact number |
| YearLevel | INT | 1st year to 4th year |
| DateEnrolled | DATE | Enrollment date |

### 2. Courses Table
| Column | Type | Description |
|--------|------|-------------|
| CourseID | INT | Primary Key, Auto-increment |
| CourseCode | VARCHAR(20) | Unique course code (e.g., CC101) |
| CourseName | VARCHAR(100) | Full course name |
| Units | INT | Number of units (1-6) |
| Instructor | VARCHAR(100) | Course instructor name |

### 3. Enrollments Table
| Column | Type | Description |
|--------|------|-------------|
| EnrollmentID | INT | Primary Key, Auto-increment |
| StudentID | INT | Foreign Key to Students |
| CourseID | INT | Foreign Key to Courses |
| EnrollmentDate | DATE | When student enrolled |
| Grade | DECIMAL(5,2) | Student's grade (0-100) |

---

## Features Implemented

| Feature | Description |
|---------|-------------|
| Database Schema | Created 3 tables with proper relationships |
| Normalization | Transformed from UNF to 1NF, 2NF, and 3NF |
| Sample Data | Inserted 12 students, 12 courses, 36 enrollments |
| SQL Queries | SELECT, INSERT, UPDATE, DELETE, JOIN, SUBQUERY |
| Indexing | Created index on LastName for faster searches |

---

## SQL Operations Included

1. **SELECT** - Retrieve data from tables
2. **INSERT** - Add new students, courses, enrollments
3. **UPDATE** - Modify student information and grades
4. **DELETE** - Remove enrollments or students
5. **JOIN** - Combine Students, Courses, and Enrollments tables
6. **SUBQUERY** - Nested queries for complex searches

---

## Reflection (What I learned)

Throughout this midterm project, I learned how to properly design tables with primary keys and foreign keys to maintain data integrity. I also understood the importance of normalization, specifically breaking down tables from UNF to 3NF to eliminate redundancy and avoid data anomalies. 
I gained knowledge on how to write different types of SQL operations including SELECT, INSERT, UPDATE, DELETE, JOIN, and subqueries. I also learned how indexing makes database searches faster by avoiding full table scans. Additionally, I learned how to use Git and GitHub to initialize a repository, commit changes, and push code. I also practiced using phpMyAdmin to execute SQL commands and manage databases. 
This project gave me hands-on experience in building a complete database system from scratch. I now understand why proper database design is important for any application that needs to store and retrieve data efficiently.
---

## How to Run This Project

1. Import `schema.sql` to create the database and tables
2. Run `data.sql` to insert sample records
3. Execute `queries.sql` to test different SQL operations
4. Check `normalization.md` for database normalization explanation
5. Review `indexing.md` to understand how indexing improves performance

---

## GitHub Repository

[IT105-Midterm-Lozano-Eunice](https://github.com/eunicelozano/IT105-Midterm-Lozano-Eunice)

---
## Declaration

I declare that this midterm project was completed by me, with the help of AI as a learning guide for the parts I did not understand. The AI assisted me in understanding database design concepts, SQL syntax, normalization, indexing, and troubleshooting errors. All code was tested and executed in phpMyAdmin, and I made sure to understand each concept before implementing it.
