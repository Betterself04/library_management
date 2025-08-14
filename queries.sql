-- 1. Show all books with author names--
SELECT b.title, a.author_name, b.genre, b.price
FROM books b
JOIN authors a ON b.author_id = a.author_id;

-- 2. Find total number of books in each genre--
SELECT genre, COUNT(*) AS total_books
FROM books
GROUP BY genre;

-- 3. List members who have not returned books yet--
SELECT m.member_name, b.title
FROM members m
JOIN transactions t ON m.member_id = t.member_id
JOIN books b ON t.book_id = b.book_id
WHERE t.return_date IS NULL;

-- 4. Most expensive book--
SELECT title, price FROM books
ORDER BY price DESC LIMIT 1;

-- 5. Create a view for active loans--
CREATE VIEW active_loans AS
SELECT m.member_name, b.title, t.issue_date
FROM members m
JOIN transactions t ON m.member_id = t.member_id
JOIN books b ON t.book_id = b.book_id
WHERE t.return_date IS NULL;

-- 6. Stored procedure: Get books by author--
DELIMITER //
CREATE PROCEDURE GetBooksByAuthor(IN authorName VARCHAR(100))
BEGIN
    SELECT b.title, b.genre, b.price
    FROM books b
    JOIN authors a ON b.author_id = a.author_id
    WHERE a.author_name = authorName;
END //
DELIMITER ;

-- Call example--
CALL GetBooksByAuthor('Chetan Bhagat');

-- 7. Example query: Find all books borrowed by a specific member--
SELECT m.member_name, b.title
FROM members m
JOIN transactions t ON m.member_id = t.member_id
JOIN books b ON t.book_id = b.book_id
WHERE m.member_name = 'Aarav Sharma';
