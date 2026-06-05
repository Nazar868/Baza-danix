Задача 1
SELECT * FROM authors;
SELECT Name, Country FROM authors WHERE Country = 'Ukraine';
SELECT Title, Genre, PublishYear FROM books ORDER BY PublishYear DESC;

Задача 2. JOIN
SELECT a.Name AS Author, b.Title AS Book
FROM authors a
JOIN authorbook ab ON a.AuthorID = ab.AuthorID
JOIN books b ON b.BookID = ab.BookID;

Задача 3. Фільтрація і сортування
SELECT Title, Genre, PublishYear
FROM books
WHERE Genre = 'Technology'
ORDER BY PublishYear DESC;

Задача 4. GROUP BY
SELECT b.Genre, COUNT(*) AS BooksCount
FROM books b
GROUP BY b.Genre
ORDER BY BooksCount DESC;

Задача 5. HAVING
SELECT b.Title, SUM(oi.Quantity * oi.UnitPrice) AS Revenue
FROM orderitem oi
JOIN books b ON b.BookID = oi.BookID
GROUP BY b.Title
HAVING Revenue > 1000
ORDER BY Revenue DESC;

Задача 6. Підзапит
SELECT b.Title
FROM books b
WHERE b.BookID IN (SELECT BookID FROM orderitem);

Задача 7. EXISTS
SELECT a.Name
FROM authors a
WHERE EXISTS (
    SELECT 1
    FROM authorbook ab
    JOIN orderitem oi ON oi.BookID = ab.BookID
    WHERE ab.AuthorID = a.AuthorID
);

Задача 8. Віконні функції
WITH sales AS (
    SELECT b.Title, b.Genre,
           SUM(oi.Quantity * oi.UnitPrice) AS Revenue
    FROM orderitem oi
    JOIN books b ON b.BookID = oi.BookID
    GROUP BY b.Title, b.Genre
)
SELECT *,
       RANK() OVER (PARTITION BY Genre ORDER BY Revenue DESC) AS GenreRank
FROM sales;

Задача 9. Базові перевірки
SELECT EmployeeID, Name, Role, Email FROM employees;
SELECT AuthorID, Name, Email, Country FROM authors;
SELECT BookID, Title, Genre, ISBN, PublishYear FROM books;

Задача 10. Фільтрація + сортування
SELECT Title, Genre, PublishYear
FROM books
WHERE Genre = 'Technology'
ORDER BY PublishYear DESC;

SELECT Name, Email
FROM authors
WHERE Country = 'Ukraine'
ORDER BY Name;

Задача 11. Головний автор
SELECT b.BookID, b.Title, a.AuthorID, a.Name AS Author
FROM authorbook ab
JOIN authors a ON a.AuthorID = ab.AuthorID
JOIN books b ON b.BookID = ab.BookID
WHERE ab.AuthorOrder = 1;

Задача 12. Співробітники ↔ книги
SELECT e.Name, b.Title, eb.Task
FROM employeebook eb
JOIN employees e ON e.EmployeeID = eb.EmployeeID
JOIN books b ON b.BookID = eb.BookID;

Задача 13. Замовлення
SELECT o.OrderID, o.OrderDate, o.ClientName,
       b.Title,
       oi.Quantity, oi.UnitPrice,
       (oi.Quantity * oi.UnitPrice) AS LineTotal
FROM orders o
JOIN orderitem oi ON oi.OrderID = o.OrderID
JOIN books b ON b.BookID = oi.BookID;

Задача 14. Рейтинги
SELECT a.AuthorID, a.Name, COUNT(*) AS BooksCount
FROM authorbook ab
JOIN authors a ON a.AuthorID = ab.AuthorID
GROUP BY a.AuthorID, a.Name;

SELECT b.BookID, b.Title,
       SUM(oi.Quantity) AS QtySold,
       SUM(oi.Quantity * oi.UnitPrice) AS Revenue
FROM orderitem oi
JOIN books b ON b.BookID = oi.BookID
GROUP BY b.BookID, b.Title;

Задача 15. HAVING
SELECT b.Title,
       SUM(oi.Quantity * oi.UnitPrice) AS Revenue
FROM orderitem oi
JOIN books b ON b.BookID = oi.BookID
GROUP BY b.Title
HAVING Revenue > 300;

Задача 16. NOT EXISTS
SELECT a.AuthorID, a.Name
FROM authors a
WHERE NOT EXISTS (
  SELECT 1
  FROM authorbook ab
  JOIN orderitem oi ON oi.BookID = ab.BookID
  WHERE ab.AuthorID = a.AuthorID
);

Задача 17. Дати
SELECT OrderID, OrderDate, ClientName, Status
FROM orders
WHERE OrderDate BETWEEN '2025-05-01' AND '2025-05-31';

Задача 18. Контракти
SELECT c.ContractID, a.Name AS Author, e.Name AS Employee,
       c.ContractType, c.StartDate, c.EndDate
FROM contracts c
LEFT JOIN authors a ON a.AuthorID = c.AuthorID
LEFT JOIN employees e ON e.EmployeeID = c.EmployeeID;

Задача 19. Віконна функція
WITH sales AS (
  SELECT b.BookID, b.Title, b.Genre,
         SUM(oi.Quantity * oi.UnitPrice) AS Revenue
  FROM orderitem oi
  JOIN books b ON b.BookID = oi.BookID
  GROUP BY b.BookID, b.Title, b.Genre
)
SELECT *,
       DENSE_RANK() OVER (PARTITION BY Genre ORDER BY Revenue DESC) AS GenreRank
FROM sales;
