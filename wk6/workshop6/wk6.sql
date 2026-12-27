--Retrieve the titles and publication years of all books published after 2000, ordered by publication year (newest first).

SELECT title, publication_year
FROM books
WHERE publication_year > 2000
ORDER BY publication_year DESC;

--Find all books with more than 5 copies owned in the fiction genre (genre_id = 1).
SELECT *
FROM books
WHERE genre_id = 1
  AND copies_owned > 5;

--List all books whose titles contain the word "History".
SELECT *
FROM books
WHERE title Like "%History%";

--Display loan information (loan_id, checkout_date, due_date) along with patron details (first_name, last_name, email) for all loans made in January 2023.     
SELECT l.loan_id,
       l.checkout_date,
       l.due_date,
       p.first_name,
       p.last_name,
       p.email
FROM loans l
INNER JOIN patrons p
    ON p.patron_id = l.patron_id
WHERE l.checkout_date >= '2023-01-01'
  AND l.checkout_date <  '2023-02-01'
ORDER BY l.checkout_date;

--Show book details (title, author's full name, genre_name) for each loan, along with the checkout_date and due_date.
SELECT l.loan_id,
       b.title,
       a.first_name || ' ' || a.last_name AS author_name,
       g.genre_name,
       l.checkout_date,
       l.due_date
FROM loans l
INNER JOIN books b   ON b.book_id = l.book_id
INNER JOIN authors a ON a.author_id = b.author_id
INNER JOIN genres g  ON g.genre_id = b.genre_id
ORDER BY l.checkout_date;

--Find pairs of patrons who live in the same city. Show both patrons' names and their city.

SELECT p1.first_name || ' ' || p1.last_name AS patron_1,
       p2.first_name || ' ' || p2.last_name AS patron_2,
       p1.city
FROM patrons p1
INNER JOIN patrons p2
    ON p1.city = p2.city
   AND p1.patron_id < p2.patron_id
ORDER BY p1.city, patron_1, patron_2;


--Find all fiction books (genre_id = 1) that have been borrowed, along with the patron name and the branch where they were borrowed from.
SELECT l.loan_id,
       b.title,
       p.first_name || ' ' || p.last_name AS patron_name,
       br.branch_name,
       l.checkout_date
FROM loans l
INNER JOIN books b     ON b.book_id = l.book_id
INNER JOIN patrons p   ON p.patron_id = l.patron_id
INNER JOIN branches br ON br.branch_id = l.branch_id
WHERE b.genre_id = 1
ORDER BY b.title, l.checkout_date;

--Basic Selection: Retrieve the titles and publication years of all books published after 2000, ordered by publication year (newest first).

SELECT title, publication_year
FROM books
WHERE publication_year > 2000
ORDER BY publication_year DESC;

--Filtering: Find all books with more than 5 copies owned in the fiction genre (genre_id = 1).

SELECT *
FROM books
WHERE genre_id = 1
  AND copies_owned > 5;
  
--Pattern Matching: List all books whose titles contain the word "History".

SELECT *
FROM books
WHERE LOWER(title) LIKE '%history%';

--JOIN Operations: Display loan information (loan_id, checkout_date, due_date) along with patron details (first_name, last_name, email) for all loans made in January 2023.

SELECT l.loan_id,
       l.checkout_date,
       l.due_date,
       p.first_name,
       p.last_name,
       p.email
FROM loans l
INNER JOIN patrons p
    ON p.patron_id = l.patron_id
WHERE l.checkout_date >= '2023-01-01'
  AND l.checkout_date <  '2023-02-01'
ORDER BY l.checkout_date;

--Multi-table JOIN: Show book details (title, author's full name, genre_name) for each loan, along with the checkout_date and due_date.

SELECT l.loan_id,
       b.title,
       a.first_name || ' ' || a.last_name AS author_name,
       g.genre_name,
       l.checkout_date,
       l.due_date
FROM loans l
INNER JOIN books b   ON b.book_id = l.book_id
INNER JOIN authors a ON a.author_id = b.author_id
INNER JOIN genres g  ON g.genre_id = b.genre_id
ORDER BY l.checkout_date;

--Self JOIN: Find pairs of patrons who live in the same city. Show both patrons' names and their city.

SELECT p1.first_name || ' ' || p1.last_name AS patron_1,
       p2.first_name || ' ' || p2.last_name AS patron_2,
       p1.city
FROM patrons p1
INNER JOIN patrons p2
    ON p1.city = p2.city
   AND p1.patron_id < p2.patron_id
ORDER BY p1.city, patron_1, patron_2;

--Multi-table JOIN with filtering: Find all fiction books (genre_id = 1) that have been borrowed, along with the patron name and the branch where they were borrowed from.

SELECT l.loan_id,
       b.title,
       p.first_name || ' ' || p.last_name AS patron_name,
       br.branch_name,
       l.checkout_date
FROM loans l
INNER JOIN books b     ON b.book_id = l.book_id
INNER JOIN patrons p   ON p.patron_id = l.patron_id
INNER JOIN branches br ON br.branch_id = l.branch_id
WHERE b.genre_id = 1
ORDER BY b.title, l.checkout_date;

--COUNT aggregation: Count the number of books in each genre category.

SELECT g.genre_name,
       COUNT(b.book_id) AS book_count
FROM genres g
LEFT JOIN books b ON b.genre_id = g.genre_id
GROUP BY g.genre_id, g.genre_name
ORDER BY book_count DESC;

--Multiple aggregations: Calculate the average, minimum, and maximum loan duration (days between checkout and return) for each library branch. Include only returned books.

SELECT br.branch_name,
       ROUND(AVG(julianday(l.return_date) - julianday(l.checkout_date)), 1) AS avg_days,
       MIN(julianday(l.return_date) - julianday(l.checkout_date)) AS min_days,
       MAX(julianday(l.return_date) - julianday(l.checkout_date)) AS max_days
FROM loans l
INNER JOIN branches br ON br.branch_id = l.branch_id
WHERE TRIM(l.return_date) <> ''
GROUP BY br.branch_id, br.branch_name;

--Conditional aggregation: Find patrons with overdue books (due_date < CURRENT_DATE and return_date = ' '), along with the count of overdue books they have.

SELECT p.patron_id,
       p.first_name,
       p.last_name,
       COUNT(*) AS overdue_count
FROM patrons p
INNER JOIN loans l ON l.patron_id = p.patron_id
WHERE l.due_date < CURRENT_DATE
  AND (l.return_date IS NULL OR TRIM(l.return_date) = '')
GROUP BY p.patron_id, p.first_name, p.last_name
ORDER BY overdue_count DESC;

--Time-based analysis: Analyze monthly borrowing trends. Show the year, month, number of loans, and number of unique patrons for each month.

SELECT strftime('%Y', checkout_date) AS year,
       strftime('%m', checkout_date) AS month,
       COUNT(*) AS loan_count,
       COUNT(DISTINCT patron_id) AS unique_patrons
FROM loans
GROUP BY year, month
ORDER BY year, month;

--BONUS: Write a query to create a simple data dictionary for the library database schema, listing table names, column names, data types, and whether they are primary keys.

SELECT m.name AS table_name,
       c.name AS column_name,
       c.type AS data_type,
       CASE WHEN c.pk > 0 THEN 'Yes' ELSE 'No' END AS is_primary_key
FROM sqlite_master m
JOIN pragma_table_info(m.name) c
WHERE m.type = 'table'
  AND m.name NOT LIKE 'sqlite_%'
ORDER BY m.name, c.cid;