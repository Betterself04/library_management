-- Create database
CREATE DATABASE library_management;
--using--
USE library_management;

-- Authors table
CREATE TABLE authors (
    author_id INT PRIMARY KEY AUTO_INCREMENT,
    author_name VARCHAR(100) NOT NULL);

-- Books table
CREATE TABLE books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    author_id INT,
    genre VARCHAR(50),
    price DECIMAL(8,2),
    FOREIGN KEY (author_id) REFERENCES authors(author_id)
);

-- Members table
CREATE TABLE members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    member_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    join_date DATE
);

-- Transactions table 
CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT,
    book_id INT,
    issue_date DATE,
    return_date DATE,
    FOREIGN KEY (member_id) REFERENCES members(member_id),
    FOREIGN KEY (book_id) REFERENCES books(book_id)
);

-- Insert authors (Indian names)
INSERT INTO authors (author_name) VALUES
('Chetan Bhagat'),
('Amish Tripathi'),
('Arundhati Roy'),
('Ruskin Bond'),
('R.K. Narayan');

-- Insert books
INSERT INTO books (title, author_id, genre, price) VALUES
('Five Point Someone', 1, 'Fiction', 250.00),
('The Immortals of Meluha', 2, 'Mythology', 320.00),
('The God of Small Things', 3, 'Literary Fiction', 280.00),
('The Room on the Roof', 4, 'Coming-of-age', 200.00),
('Malgudi Days', 5, 'Short Stories', 180.00),
('2 States', 1, 'Romance', 240.00),
('Sita: Warrior of Mithila', 2, 'Mythology', 350.00),
('The Ministry of Utmost Happiness', 3, 'Literary Fiction', 300.00),
('The Blue Umbrella', 4, 'Children', 150.00),
('Swami and Friends', 5, 'Coming-of-age', 190.00);

-- Insert members
INSERT INTO members (member_name, email, join_date) VALUES
('Aarav Sharma', 'aarav.sharma@example.com', '2024-01-15'),
('Priya Singh', 'priya.singh@example.com', '2024-02-20'),
('Rahul Verma', 'rahul.verma@example.com', '2024-03-05'),
('Neha Iyer', 'neha.iyer@example.com', '2024-04-10'),
('Rohan Das', 'rohan.das@example.com', '2024-05-12');

-- Insert transactions
INSERT INTO transactions (member_id, book_id, issue_date, return_date) VALUES
(1, 1, '2024-06-01', '2024-06-15'),
(2, 2, '2024-06-05', '2024-06-20'),
(3, 3, '2024-06-07', NULL),
(4, 4, '2024-06-09', '2024-06-25'),
(5, 5, '2024-06-11', NULL),
(1, 6, '2024-06-15', NULL),
(2, 7, '2024-06-17', '2024-07-01'),
(3, 8, '2024-06-19', NULL),
(4, 9, '2024-06-21', NULL),
(5, 10, '2024-06-23', NULL);
