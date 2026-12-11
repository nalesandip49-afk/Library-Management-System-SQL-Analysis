# 📚 Library Management System – SQL Analysis

## Project Overview

This project uses PostgreSQL and SQL to explore library operations through three relational tables: `members`, `books`, and `borrowings`. The SQL script covers database creation, data quality checks, table relationships, joins, and 20 business questions about library borrowing activity.

## Project Objectives

- Create and manage relational database tables.
- Perform data cleaning and validation checks.
- Establish primary-key and foreign-key relationships.
- Retrieve related information using SQL joins.
- Analyze member borrowing activity.
- Identify frequently borrowed books and popular categories.
- Find members and books with no borrowing history.
- Prepare a library borrowing summary.

## Tools & Technologies

- **Database:** PostgreSQL
- **Language:** SQL
- **Concepts:** Data validation, primary keys, foreign keys, INNER JOIN, LEFT JOIN, aggregate functions, GROUP BY, ORDER BY, CASE WHEN, and conditional filtering.

## Database Structure

| Table | Description |
|---|---|
| `members` | Member details, city, and membership date. |
| `books` | Book titles, authors, categories, and prices. |
| `borrowings` | Borrowing transactions, dates, and status. |

### Table Relationships

- `members.member_id` → `borrowings.member_id`
- `books.book_id` → `borrowings.book_id`

## Project Workflow

### 1. Database Creation
- Created the three relational tables.
- Defined primary keys.
- Established foreign-key relationships between members, books, and borrowing transactions.

### 2. Data Cleaning & Validation
The SQL script includes checks for:
- NULL values in important book, member, and borrowing fields.
- Book prices that are zero or negative.
- Borrowing statuses outside the expected values (`Borrowed`, `Returned`).
- Return dates earlier than borrowing dates.
- Borrowing records without matching members or books.

### 3. SQL Joins
- INNER JOIN
- LEFT JOIN
- Joining the three tables to retrieve member, book, and borrowing details.

### 4. Business Questions
The script addresses 20 questions, including:
1. Display all members.
2. Display all books.
3. Display all borrowing transactions.
4. Find the total number of members.
5. Find the total number of books.
6. Display member names and borrowing IDs.
7. Display member names, book IDs, and borrowing dates.
8. Display member names and book titles.
9. Display complete borrowing information.
10. Find all books currently borrowed.
11. Find all books borrowed by a particular member.
12. Find borrowed Technology books.
13. Calculate how many books each member has borrowed.
14. Find the top five members with the most borrowings.
15. Find the most borrowed books.
16. Count borrowings by book category.
17. Find members who have never borrowed a book.
18. Find books that have never been borrowed.
19. Find the most popular book category.
20. Create a library borrowing summary.

## Project Files

- `README.md` – Project documentation.
- `Library_Management_Analysis.sql` – SQL script for table creation, validation, joins, and business analysis.
- `books.csv` – Book dataset containing 50 book records.

## Learning Outcomes

This project provided practical experience with:
- Relational database design.
- Primary and foreign keys.
- Data quality checks using SQL.
- INNER JOIN and LEFT JOIN.
- Aggregate functions and grouping.
- Sorting and conditional filtering.
- Translating business questions into SQL queries.

## Conclusion

This project demonstrates how SQL can be used to organize relational data, validate records, connect related tables, and answer practical questions about library borrowing activities. It is part of my ongoing Data Analytics learning journey and portfolio development.
