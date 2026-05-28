CREATE DATABASE LibraryDB;
CREATE TABLE Books(BookID INT PRIMARY KEY, Title VARCHAR(100), Author VARCHAR(50), Price DECIMAL, Category VARCHAR(30), PublishYear INT);
CREATE TABLE Members(MemberID INT PRIMARY KEY, Name VARCHAR(50), Email VARCHAR(100), JoinDate DATE);
INSERT INTO Books(BookID, Title, Author, Price, Category, PublishYear) VALUES 
(1, 'Artificial Intelligence', 'John', 850, 'Tech', 2021), 
(2, 'A Brief History of Time', 'Stephen Hawkings', 600, 'Science', 2010), 
(3, 'SQL', 'Paul', 950, 'Tech', 2018), 
(4, 'The Art of War', 'Sun Tzu', 400, 'History', 2005), 
(5, 'Algebra', 'James', 300, 'Mathematics', 2022);
INSERT INTO Members(MemberID, Name, Email, JoinDate) VALUES 
(101, 'Ali', 'ali@example.com', '2023-03-15'), 
(102, 'Sara', 'sara@example.com', '2021-11-10'), 
(103, 'Usman', 'usman@example.com', '2022-06-25');
SELECT * FROM Books WHERE Price>500;
SELECT * FROM BOOKS WHERE PublishYear>2015;
SELECT * FROM Members WHERE JoinDate>'2022-01-01';
SELECT COUNT(*) AS TotalBooks FROM Books;
SELECT AVG(Price) AS AveragePrice FROM Books;
SELECT MAX(Price) AS HighestPrice, MIN(Price) AS LowestPrice FROM Books;
SELECT * FROM BOOKS WHERE Price BETWEEN 300 AND 1000;
SELECT * FROM Books WHERE Title LIKE 'A%';
SELECT * FROM Books WHERE Category IN ('Science', 'Technology', 'History');
SELECT Category, COUNT(*) AS NumberofBooksinEachCategory FROM Books GROUP BY Category;
SELECT Category, AVG(Price) AS AveragePricebyCategory FROM Books GROUP BY Category;
SELECT * FROM Books WHERE PRICE > (SELECT AVG(Price) FROM Books);
SELECT * FROM Members WHERE YEAR(JoinDate) < (SELECT MIN(PublishYear) FROM Books);
SELECT Title, Author FROM Books WHERE Price = (SELECT MAX(Price) FROM Books);
SELECT * FROM Books ORDER BY Price DESC;
SELECT TOP 3 * FROM Books ORDER BY Price DESC;