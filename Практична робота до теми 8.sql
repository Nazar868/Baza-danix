Задача 1
SELECT UPPER(Name) AS AuthorNameUpper
FROM Authors;

SELECT CONCAT(Name, ' <', Email, '>') AS Signature
FROM Employees;

SELECT Name, Email
FROM Employees
WHERE Email LIKE '%pub.ch%';

SELECT Title, LENGTH(Title) AS TitleLength
FROM Books;

Задача 2
SELECT OrderID, ROUND(SUM(Quantity * UnitPrice), 2) AS TotalRevenue
FROM OrderItem
GROUP BY OrderID;

SELECT ROUND(AVG(UnitPrice), 2) AS AvgBookPrice
FROM OrderItem;

SELECT OrderItemID, Quantity, MOD(Quantity, 2) AS IsOdd
FROM OrderItem;

Задача 3
SELECT CURDATE() AS Today;

SELECT OrderID, OrderDate,
       DATEDIFF(CURDATE(), OrderDate) AS DaysAgo
FROM Orders
WHERE DATEDIFF(CURDATE(), OrderDate) > 100;

SELECT ContractID,
       YEAR(StartDate) AS YearStart,
       MONTH(StartDate) AS MonthStart
FROM Contracts;

Задача 4
SELECT ContractID,
       IF(EndDate IS NULL, 'Active', 'Closed') AS ContractStatus
FROM Contracts;

SELECT Title, PublishYear,
       CASE
         WHEN PublishYear >= 2025 THEN 'Нові видання'
         WHEN PublishYear BETWEEN 2020 AND 2024 THEN 'Сучасні'
         ELSE 'Архів'
       END AS Category
FROM Books;

Задача 5
SELECT Name, IFNULL(Phone, '— не вказано —') AS PhoneDisplay
FROM Authors;

SELECT Name, Email,
       IF(Email LIKE '%@%', 'Valid email', 'Invalid email') AS CheckEmail
FROM Employees;



