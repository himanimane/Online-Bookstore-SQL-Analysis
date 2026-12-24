--Create Database
CREATE DATABASE onlineBookstore;

--Create Book Tables
DROP TABLE IF EXISTS Books;
CREATE TABLE Books(
	Book_ID SERIAL PRIMARY KEY,
	Title VARCHAR(100),
	Author VARCHAR(100),
	Genre VARCHAR(50),
	Published_Year INT,
	Price NUMERIC(10,2),
	Stock INT
	);

--Create customer Table
DROP TABLE IF EXISTS Customer;
CREATE TABLE Customers(
	Customer_ID SERIAL PRIMARY KEY,
	Name VARCHAR(100),
	Email VARCHAR(100),
	Phone VARCHAR(15),
	City VARCHAR(50),
	Country VARCHAR(150)
);

--Create Order Table
DROP TABLE IF EXISTS Orders;
CREATE TABLE Orders(
	Order_ID SERIAL PRIMARY KEY,
	Customer_ID INT REFERENCES Customers(Customer_ID),
	Book_ID INT REFERENCES Books(Book_ID),
	Order_Date DATE,
	Quantity INT,
	Total_Amount NUMERIC(10,2)

);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

--Import Data into Books Table
--Import Data into Customers Table
--Import Data into Orders Table

--1) Retrieve all books in the "Fiction" genre:

SELECT * FROM BOOKS
WHERE GENRE = 'Fiction';

--2) Find books published after the year 1950:

SELECT * FROM BOOKS
WHERE published_year > 1950
ORDER BY Published_Year ASC;

--3) List all customers from the Canada:

SELECT * FROM Customers
WHERE country = 'Canada';

--4) show orders placed in  November 2023;

SELECT * FROM Orders
WHERE ORDER_DATE BETWEEN '2023-11-01'AND '2023-11-30'
ORDER BY ORDER_DATE ASC;


--5) Retrieve the total stock of books available:

SELECT SUM(Stock) AS TOTAL_STOCK
FROM BOOKS;

--6) Find the details of the most expensive book:

SELECT * FROM BOOKS
ORDER BY PRICE DESC
LIMIT 1;


--7) show all the customers who ordered more than 1 quantity of book:

SELECT CUSTOMER_ID, QUANTITY FROM ORDERS
WHERE QUANTITY >1 
ORDER BY QUANTITY ASC;

--8) Retrieve all orders where the total amount exceed $20:

SELECT * FROM ORDERS
WHERE TOTAL_AMOUNT >20
ORDER BY TOTAL_AMOUNT ASC;

--9) list all genre available in the books table

SELECT DISTINCT GENRE FROM BOOKS;

-- 10) find the book with the lowest stock:
SELECT * FROM BOOKS
ORDER BY STOCK
LIMIT 1;

--11) calculate the total revenue generated from all the orders
 SELECT SUM(TOTAL_AMOUNT) from orders;


--12) retrieve the total number of books sold for each genre

SELECT B.GENRE, SUM(O.QUANTITY) AS TOTAL_BOOKS_SOLD
FROM ORDERS O
JOIN BOOKS B
ON O.BOOK_ID=B.BOOK_ID
GROUP BY B.GENRE;

--13) find the average price of books in the "Fanatacy" genre:
SELECT AVG(PRICE) AS AVG_PRICE
FROM BOOKS
WHERE GENRE = 'Fantacy';

--14) List all the customers who have placed at least 2 orders:
SELECT O.Customer_ID , C.Name,COUNT(O.order_ID) AS Order_Count
From ORDERS O
JOIN CUSTOMERS C
ON O.CUSTOMER_ID = C.CUSTOMER_ID
GROUP BY O.CUSTOMER_ID,C.NAME
HAVING COUNT(ORDER_ID)>=2
ORDER BY ORDER_COUNT ASC;

--15) Find the most frequently ordered book:
SELECT O.BOOK_ID, B.TITLE ,COUNT(O.ORDER_ID) AS ORDER_COUNT
FROM ORDERS O
JOIN BOOKS B
ON O.BOOK_ID=B.BOOK_ID
GROUP BY O.BOOK_ID, B.TITLE
ORDER BY ORDER_COUNT DESC
LIMIT 1;

--16) show the top 3 of most  expensive books of 'Fantacy' Genre:
SELECT * FROM BOOKS
WHERE GENRE = 'Fantacy'
ORDER BY PRICE DESC;

--17) retrieve the total quantity of books sold by each author:

SELECT B.AUTHOR , SUM(O.QUANTITY) AS TOTAL_BOOKS_SOLD
	FROM ORDERS O
	JOIN BOOKS B
	ON O.BOOK_ID = B.BOOK_ID
	GROUP BY B.AUTHOR
	ORDER BY TOTAL_BOOKS_SOLD DESC;

--18) list the cities where customers who spent over $30 are located:

SELECT DISTINCT C.CITY, O.TOTAL_AMOUNT 
	FROM ORDERS O
	JOIN CUSTOMERS C
	ON O.CUSTOMER_ID = C.CUSTOMER_ID
	WHERE TOTAL_AMOUNT>30;

--19) find the customer who spent most amount on oders: 
SELECT C.CUSTOMER_ID , C.NAME , SUM(O.TOTAL_AMOUNT)AS TOTAL_SPENT
	FROM ORDERS O
	JOIN CUSTOMERS C
	ON O.CUSTOMER_ID = C.CUSTOMER_ID
	GROUP BY C.CUSTOMER_ID , C.NAME
	ORDER BY TOTAL_SPENT DESC
	LIMIT 1;

--20) Calculate the stock remaining after fulfilling all orders:
SELECT B.BOOK_ID, B.TITLE,B.STOCK,
	COALESCE (SUM(O.QUANTITY),0) AS ORDER_QUANTITY
	FROM BOOKS B
	LEFT JOIN ORDERS O
	ON B.BOOK_ID = O.BOOK_ID
	GROUP BY B.BOOK_ID
	ORDER BY B.BOOK_ID;
	