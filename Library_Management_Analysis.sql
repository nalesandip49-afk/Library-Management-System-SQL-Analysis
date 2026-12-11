-- Creating Member table
CREATE TABLE members (
    member_id INT PRIMARY KEY,
    member_name VARCHAR(100) NOT NULL,
    city VARCHAR(50),
    membership_date DATE
);

-- Creating Book Table
CREATE TABLE books (
    book_id INTEGER PRIMARY KEY,
    book_title VARCHAR(100) NOT NULL,
    author VARCHAR(50),
    category VARCHAR(50),
    price NUMERIC(10,2)
);

-- Creating Borrowings table
CREATE TABLE borrowings (
    borrowing_id INT PRIMARY KEY,
    member_id INT,
    book_id INT,
    borrow_date DATE,
    return_date DATE,
    status VARCHAR(100),
    CONSTRAINT fk_borrowing_member FOREIGN KEY (member_id)
        REFERENCES members(member_id),
    CONSTRAINT fk_borrowing_book FOREIGN KEY (book_id)
        REFERENCES books(book_id)
);

SELECT * FROM books;
SELECT * FROM members;
SELECT * FROM borrowings;

SELECT COUNT(*) AS total_books FROM books;
SELECT COUNT(*) AS total_members FROM members;
SELECT COUNT(*) AS total_borrowings FROM borrowings;

-- Data cleaning
SELECT * FROM books
WHERE book_id IS NULL
   OR book_title IS NULL
   OR author IS NULL
   OR category IS NULL
   OR price IS NULL;

SELECT * FROM books
WHERE price <= 0;

SELECT * FROM members
WHERE member_id IS NULL
   OR member_name IS NULL;

SELECT * FROM borrowings
WHERE borrowing_id IS NULL;

SELECT * FROM borrowings
WHERE status NOT IN ('Borrowed', 'Returned');

SELECT * FROM borrowings
WHERE return_date < borrow_date;

SELECT br.*
FROM borrowings AS br
LEFT JOIN members AS m
    ON br.member_id = m.member_id
WHERE m.member_id IS NULL;

SELECT br.*
FROM borrowings AS br
LEFT JOIN books AS b
    ON br.book_id = b.book_id
WHERE b.book_id IS NULL;

-- INNER JOIN
SELECT m.member_name, br.borrowing_id
FROM members AS m
INNER JOIN borrowings AS br
    ON br.member_id = m.member_id;

-- LEFT JOIN: members who have not borrowed any books
SELECT m.member_id, m.member_name
FROM members AS m
LEFT JOIN borrowings AS br
    ON br.member_id = m.member_id
WHERE br.borrowing_id IS NULL;

-- Joining all three tables
SELECT m.member_name, b.book_title, br.borrow_date, br.status
FROM borrowings AS br
INNER JOIN members AS m
    ON m.member_id = br.member_id
INNER JOIN books AS b
    ON b.book_id = br.book_id;

-- Business questions

-- Q1. Display all members.
SELECT * FROM members;

-- Q2. Display all books.
SELECT * FROM books;

-- Q3. Display all borrowing transactions.
SELECT * FROM borrowings;

-- Q4. Find the total number of members.
SELECT COUNT(*) AS total_member
FROM members;

-- Q5. Find the total number of books.
SELECT COUNT(*) AS total_books
FROM books;

-- Q6. Display member name and borrowing ID.
SELECT m.member_name, br.borrowing_id
FROM borrowings AS br
INNER JOIN members AS m
    ON m.member_id = br.member_id;

-- Q7. Display member name, book ID and borrow date.
SELECT m.member_name, b.book_id, br.borrow_date
FROM members AS m
INNER JOIN borrowings AS br
    ON m.member_id = br.member_id
INNER JOIN books AS b
    ON br.book_id = b.book_id;

-- Q8. Display member name and book title.
SELECT m.member_name, b.book_title
FROM members AS m
INNER JOIN borrowings AS br
    ON m.member_id = br.member_id
INNER JOIN books AS b
    ON b.book_id = br.book_id;

-- Q9. Display complete borrowing information.
SELECT br.borrowing_id, br.borrow_date, br.status, m.member_name
FROM borrowings AS br
INNER JOIN members AS m
    ON m.member_id = br.member_id;

-- Q10. Find all books currently borrowed.
SELECT m.member_name, b.book_title, br.borrow_date, br.status
FROM borrowings AS br
INNER JOIN books AS b
    ON b.book_id = br.book_id
INNER JOIN members AS m
    ON m.member_id = br.member_id
WHERE br.status = 'Borrowed';

-- Q11. Find all books borrowed by a particular member.
SELECT b.book_title, m.member_name, br.borrow_date, br.status
FROM books AS b
INNER JOIN borrowings AS br
    ON b.book_id = br.book_id
INNER JOIN members AS m
    ON m.member_id = br.member_id
WHERE m.member_name = 'Aarav Sharma';

-- If no full name is available for the member.
SELECT b.book_title, m.member_name, br.borrow_date, br.status
FROM books AS b
INNER JOIN borrowings AS br
    ON b.book_id = br.book_id
INNER JOIN members AS m
    ON m.member_id = br.member_id
WHERE m.member_name LIKE '%Sharma%';

-- Q12. Find Technology books that have been borrowed.
SELECT b.book_title, b.author, b.category, m.member_name, br.borrow_date
FROM books AS b
INNER JOIN borrowings AS br
    ON b.book_id = br.book_id
INNER JOIN members AS m
    ON m.member_id = br.member_id
WHERE b.category = 'Technology'
  AND br.status = 'Borrowed';

-- Q13. Find how many books each member has borrowed.
SELECT m.member_id, m.member_name, COUNT(br.borrowing_id) AS total_books
FROM members AS m
INNER JOIN borrowings AS br
    ON m.member_id = br.member_id
GROUP BY m.member_id, m.member_name
ORDER BY total_books DESC;

-- Q14. Find the top 5 members who borrowed the most books.
SELECT m.member_id, m.member_name, COUNT(br.borrowing_id) AS total_books
FROM members AS m
INNER JOIN borrowings AS br
    ON m.member_id = br.member_id
GROUP BY m.member_id, m.member_name
ORDER BY total_books DESC
LIMIT 5;

-- Q15. Find the most borrowed books.
SELECT b.book_id, b.book_title, COUNT(br.borrowing_id) AS most_borrowed
FROM books AS b
INNER JOIN borrowings AS br
    ON b.book_id = br.book_id
GROUP BY b.book_title, b.book_id
ORDER BY most_borrowed DESC;

-- Q16. Find the number of borrowings by category.
SELECT b.category, COUNT(br.borrowing_id) AS number_of_borrowing
FROM books AS b
INNER JOIN borrowings AS br
    ON b.book_id = br.book_id
GROUP BY b.category
ORDER BY number_of_borrowing DESC;

-- Q17. Find members who have never borrowed a book.
SELECT m.member_id, m.member_name
FROM members AS m
LEFT JOIN borrowings AS br
    ON br.member_id = m.member_id
WHERE br.member_id IS NULL;

-- Q18. Find books that have never been borrowed.
SELECT b.book_id, b.book_title, b.category
FROM books AS b
LEFT JOIN borrowings AS br
    ON br.book_id = b.book_id
WHERE br.book_id IS NULL;

-- Q19. Find the most popular book category.
SELECT b.category, COUNT(br.borrowing_id) AS number_of_borrowing
FROM books AS b
INNER JOIN borrowings AS br
    ON b.book_id = br.book_id
GROUP BY b.category
ORDER BY number_of_borrowing DESC
LIMIT 1;

-- Q20. Create a complete library borrowing summary.
-- Active members
SELECT
    COUNT(DISTINCT member_id) AS active_members,
    COUNT(DISTINCT borrowing_id) AS total_borrowings,
    COUNT(DISTINCT book_id) AS book_borrowed,
    COUNT(DISTINCT CASE
        WHEN status = 'Borrowed' THEN borrowing_id
    END) AS current_borrowed,
    COUNT(DISTINCT CASE
        WHEN status = 'Returned' THEN borrowing_id
    END) AS returned_borrowed
FROM borrowings;

-- Total Books borrowed
-- Currently borrowed
-- Returned books
