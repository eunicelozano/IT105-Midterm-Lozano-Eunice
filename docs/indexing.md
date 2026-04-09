# Database Indexing: Student System

**Student:** Eunice Lozano  
**System:** Student Management System  
**Date:** April 9, 2026

---

## What changed?

Before indexing, when I ran `SELECT * FROM Students WHERE LastName LIKE 'R%';`, the database scanned all 12 rows in the Students table one by one to find students with last names starting with 'R'.

After I created the index using `CREATE INDEX idx_lastname ON Students(LastName);`, the same query became faster because the database used the index to jump directly to the matching rows instead of scanning everything.

---

## Why faster?

The query became faster because:

- **Without index:** Full table scan - database checked every row (12 rows checked)
- **With index:** Index seek - database jumped directly to last names starting with 'R' (only 2 rows checked)

It's like looking for a name in a phone book. You don't read every name from page 1. You flip directly to the letter 'R' and find it quickly.

---

## Why indexing is important?

1. **Speed** - Queries run much faster, especially on large tables
2. **Efficiency** - Database uses less CPU and memory
3. **Scalability** - Performance stays good even with millions of records
4. **User Experience** - Users get search results instantly

---

## Commands Tested

```sql
-- Query without index
SELECT * FROM Students WHERE LastName LIKE 'R%';

-- Create index
CREATE INDEX idx_lastname ON Students(LastName);

-- Query with index (faster)
SELECT * FROM Students WHERE LastName LIKE 'R%';

-- View all indexes
SHOW INDEX FROM Students;

-- Remove index
DROP INDEX idx_lastname ON Students;