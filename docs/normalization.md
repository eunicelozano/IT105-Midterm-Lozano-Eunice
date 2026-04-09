# Database Normalization: Student System

**Student:** Eunice Lozano  
**System:** Student Management System  
**Date:** April 9, 2026

---

## What is Normalization?
Normalization is the process of organizing data in a database to reduce redundancy and improve data integrity. It involves breaking down tables into smaller, related tables.

---

## UNF (Unnormalized Form)
A table that contains repeating groups or multiple values in a single cell.

### Example Table: StudentCourses_UNF

| StudentID | StudentName | Courses |
|-----------|-------------|---------|
| 101 | Juan Dela Cruz | CS101, MATH201, ENGL101 |
| 102 | Maria Santos | CS101, PHYS101 |
| 103 | Jose Rizal | MATH201, ENGL101, HIST101 |

**Problems in UNF:**
- ❌ Multiple course codes in one cell (not atomic)
- ❌ Difficult to search for specific courses
- ❌ Cannot use course codes as foreign keys
- ❌ Violates database design rules

---

## 1NF (First Normal Form)
To achieve 1NF:
1. Remove repeating groups
2. Create a separate row for each value
3. Ensure each cell contains a single value (atomic)

### Table: StudentCourses_1NF

| StudentID | StudentName | CourseCode |
|-----------|-------------|------------|
| 101 | Juan Dela Cruz | CS101 |
| 101 | Juan Dela Cruz | MATH201 |
| 101 | Juan Dela Cruz | ENGL101 |
| 102 | Maria Santos | CS101 |
| 102 | Maria Santos | PHYS101 |
| 103 | Jose Rizal | MATH201 |
| 103 | Jose Rizal | ENGL101 |
| 103 | Jose Rizal | HIST101 |

**Improvements in 1NF:**
- ✅ Each cell has single value
- ✅ Easy to search for students in a specific course
- ✅ Data is atomic

**Remaining Problems:**
- ⚠️ Redundant StudentName repeated multiple times
- ⚠️ Partial dependency: StudentName depends only on StudentID, not on the whole key

---

## 2NF (Second Normal Form)
To achieve 2NF:
1. Must be in 1NF first
2. Remove partial dependencies (attributes that depend on only PART of the primary key)

In 1NF table, the primary key is (StudentID, CourseCode).  
**Problem:** StudentName depends ONLY on StudentID, not on CourseCode.

### Solution: Split into TWO tables

### Table 1: Students_2NF

| StudentID | StudentName |
|-----------|-------------|
| 101 | Juan Dela Cruz |
| 102 | Maria Santos |
| 103 | Jose Rizal |

### Table 2: Enrollments_2NF

| StudentID | CourseCode |
|-----------|------------|
| 101 | CS101 |
| 101 | MATH201 |
| 101 | ENGL101 |
| 102 | CS101 |
| 102 | PHYS101 |
| 103 | MATH201 |
| 103 | ENGL101 |
| 103 | HIST101 |

**Improvements in 2NF:**
- ✅ No more partial dependencies
- ✅ StudentName stored only once
- ✅ Update student name in one place only
- ✅ Eliminated data redundancy

**Remaining Problems:**
- ⚠️ Transitive dependency may still exist if we add more attributes

---

## 3NF (Third Normal Form)
To achieve 3NF:
1. Must be in 2NF first
2. Remove transitive dependencies (non-key attributes that depend on other non-key attributes)

### Example: Adding more details creates transitive dependency

### Before 3NF (has transitive dependency):

**Students table with instructor info:**

| StudentID | StudentName | CourseCode | Instructor | InstructorOffice |
|-----------|-------------|------------|------------|------------------|
| 101 | Juan | CS101 | Prof. Smith | Room 201 |
| 101 | Juan | MATH201 | Prof. Jones | Room 105 |

**Problem:** InstructorOffice depends on Instructor, not on StudentID. This is a transitive dependency:  
StudentID → CourseCode → Instructor → InstructorOffice

### After 3NF: Split into THREE tables

### Table 1: Students_3NF

| StudentID | StudentName |
|-----------|-------------|
| 101 | Juan Dela Cruz |
| 102 | Maria Santos |
| 103 | Jose Rizal |

### Table 2: Courses_3NF

| CourseCode | CourseName | InstructorID |
|------------|------------|--------------|
| CS101 | Computer Science 101 | 1 |
| MATH201 | Calculus | 2 |
| ENGL101 | English Literature | 3 |
| PHYS101 | Physics 101 | 2 |
| HIST101 | Philippine History | 4 |

### Table 3: Instructors_3NF

| InstructorID | InstructorName | Office |
|--------------|----------------|--------|
| 1 | Prof. Smith | Room 201 |
| 2 | Prof. Jones | Room 105 |
| 3 | Prof. Garcia | Room 108 |
| 4 | Prof. Reyes | Room 112 |

### Table 4: Enrollments_3NF

| StudentID | CourseCode | EnrollmentDate | Grade |
|-----------|------------|----------------|-------|
| 101 | CS101 | 2026-01-15 | 92.5 |
| 101 | MATH201 | 2026-01-15 | 88.0 |
| 102 | CS101 | 2026-01-16 | 94.0 |
| 102 | PHYS101 | 2026-01-16 | 85.5 |
| 103 | MATH201 | 2026-01-15 | 91.0 |

---

## Summary of Changes

| Normal Form | Key Action | Problem Solved |
|-------------|------------|----------------|
| **UNF → 1NF** | Remove repeating groups, make atomic values | Multiple values in one cell |
| **1NF → 2NF** | Remove partial dependencies | Data depends on part of primary key |
| **2NF → 3NF** | Remove transitive dependencies | Non-key depends on another non-key |

## Final 3NF Database Structure for Student System
