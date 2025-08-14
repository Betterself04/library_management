
# Library Management System - SQL Project

This project demonstrates my SQL proficiency using a **Library Management System** database.  
It includes:
- Database creation
- Table relationships
- CRUD operations
- Joins
- Aggregate functions
- Subqueries
- Views
- Stored procedures

---

## 📌 Features
- Manage books, authors, members, and transactions
- Issue and return tracking
- Generate reports with SQL queries

---

## 📂 Files
- `library_db.sql` → Database creation & sample data
- `queries.sql` → SQL queries demonstrating skills

---

## 🛠️ How to Run
1. Install MySQL or use an online SQL compiler.
2. Run `library_db.sql` to create and populate the database.
3. Run queries from `queries.sql` to test functionality.

---

## 📜 Example Queries
```sql
-- Find all books borrowed by a specific member
SELECT m.member_name, b.title
FROM members m
JOIN transactions t ON m.member_id = t.member_id
JOIN books b ON t.book_id = b.book_id
WHERE m.member_name = 'Alice Johnson';
