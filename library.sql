-- Digital Library System

-- 1.Create Tables like books,students and issuedbooks

CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(100),
    category VARCHAR(50)
);

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE IssuedBooks (
    issue_id INT PRIMARY KEY,
    book_id INT,
    student_id INT,
    issue_date DATE,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);

-- 2.Inserting Sample Data

INSERT INTO Books VALUES
(1, 'Java Basics', 'Education'),
(2, 'Data Science', 'Science'),
(3, 'World History', 'History');

INSERT INTO Students VALUES
(1, 'Ravi'),
(2, 'Meena'),
(3, 'Karthik');

INSERT INTO IssuedBooks VALUES
(1, 1, 1, '2026-03-01', NULL),
(2, 2, 2, '2026-03-20', '2026-03-25'),
(3, 3, 3, '2025-01-10', NULL);


-- 3.Overdue Books (which are more than 14 days)

SELECT s.name, b.title, i.issue_date,
       DATEDIFF(CURRENT_DATE, i.issue_date) AS days_overdue
FROM IssuedBooks i
JOIN Students s ON i.student_id = s.student_id
JOIN Books b ON i.book_id = b.book_id
WHERE i.return_date IS NULL
AND DATEDIFF(CURRENT_DATE, i.issue_date) > 14;


-- 4.Popular Book Categories

SELECT b.category, COUNT(*) AS total_borrowed
FROM IssuedBooks i
JOIN Books b ON i.book_id = b.book_id
GROUP BY b.category
ORDER BY total_borrowed DESC;


-- 5.Remove Inactive Students (no borrow in last 3 years)

DELETE FROM Students
WHERE student_id NOT IN (
    SELECT DISTINCT student_id
    FROM IssuedBooks
    WHERE issue_date >= CURRENT_DATE - INTERVAL 3 YEAR
);