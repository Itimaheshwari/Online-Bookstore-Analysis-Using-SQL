-- Create Tables
DROP TABLE IF EXISTS Books;
CREATE TABLE Books (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);
DROP TABLE IF EXISTS customers;
CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);
DROP TABLE IF EXISTS orders;
CREATE TABLE Orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10, 2)
);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

-- Import Data into Books Table
COPY Books(Book_ID, Title, Author, Genre, Published_Year, Price, Stock) 
FROM 'C:\sql\Books (1).csv' 
CSV HEADER;

-- Import Data into Customers Table
COPY Customers(Customer_ID, Name, Email, Phone, City, Country) 
FROM 'C:\sql\Customers (2).csv' 
CSV HEADER;

-- Import Data into Orders Table
COPY Orders(Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount) 
FROM 'C:\sql\Orders (1).csv' 
CSV HEADER;

--1) Retrive all books in the "Fiction" genre
SELECT*FROM Books
WHERE genre ='Fiction';

-- 2)Find books published after the year 1950s
SELECT*FROM books
WHERE published_year>1950;

-- 3)List all the customers from the canada:
SELECT * FROM Customers
WHERE country='Canada';

-- 4)Show orders placed in november 2023:
SELECT*FROM Orders 
WHERE order_date BETWEEN'2023-11-01'AND '2023-11-30';

--5) Retrive the total stock of books available:

SELECT SUM(stock) AS total_stock
FROM Books;

-- 6)Find the details of the most expensive books:
SELECT
	*
FROM
	BOOKS
ORDER BY
	PRICE DESC
LIMIT
	1;

	
-- 7)Show all customers who ordered more than 1 quantity of a book:
SELECT*FROM Orders
WHERE quantity >1;

-- 8)Retrieve all order where the total amount exceeds $20:
SELECT*FROM Orders
WHERE total_amount >20;

-- 9)List all genres available in the books table:
SELECT DISTINCT genre FROM BOOKS;

--10) Find the books with the lowest stock:
SELECT*FROM Books 
ORDER BY stock 
LIMIT 1;

-- 11) calculate the total revenue generated from all orders:
SELECT*FROM Orders
SELECT SUM(total_amount) AS total_revenue FROM Orders;

-- Retrieve the total number of books sold for each genre:
SELECT*FROM Books;

SELECT b.Genre,SUM(o.Quantity) AS total_book_sold
FROM Orders o
JOIN
Books b ON o.book_id=b.book_id
GROUP BY b.Genre;

--12) Find the average Price of books in the "Fantasy" genre

SELECT AVG(price) AS average_price
FROM Books
WHERE genre='Fantasy';

--13) List customers who have placed at least 2 orders:
SELECT customer_id , COUNT(order_id) AS order_count
FROM Orders
GROUP BY customer_id
HAVING COUNT(order_id)>=2;

-- 14)Find the most frequently ordered book:
SELECT o.Book_id ,b.title,COUNT(o.order_id) AS order_count
FROM orders o
JOIN books b ON o.book_id= b.book_id
GROUP BY o.book_id,b.title
ORDER BY order_count DESC
LIMIT 1

-- 5)Show the  top 3 most expensive books of 'Fantasy' Genre:
SELECT*FROM Books
WHERE genre = 'Fantasy'
Order BY price DESC
LIMIT 3;

-- 6)Retrieve the total quantity of books sold by each author:
SELECT b.author , SUM(o.quantity) AS total_quantity_sold
FROM orders o
JOIN books b ON o.book_id=b.book_id
GROUP BY b.author;

-- 7) List the cities where customers who spent over $30  are located:
SELECT*FROM Orders;

SELECT  DISTINCT c.city , total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.
WHERE o.total_amount>30;

-- 8)Find the customer who spent the most on orders:
SELECT c.customer_id, c.name, SUM(o.total_amount) AS Total_Spent
FROM orders o
JOIN customers c ON o.customer_id=c.customer_id
GROUP BY c.customer_id ,c.name
ORDER BY Total_Spent DESC;

-- 9) Calculate the stock remaining after fulfilling all orders:
SELECT b.book_id, b.title, b.stock, COALESCE(SUM(o.quantity),0) AS Order_quantity,  
	b.stock- COALESCE(SUM(o.quantity),0) AS Remaining_Quantity
FROM books b
LEFT JOIN orders o ON b.book_id=o.book_id
GROUP BY b.book_id ORDER BY b.book_id;


























