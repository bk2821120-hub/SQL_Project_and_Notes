

CREATE TABLE Orders (
    Order_ID INT PRIMARY KEY,
    Customer_ID INT,
    Book_ID INT,
    Order_Date DATE,
    Quantity INT,
    Total_Amount DECIMAL(10, 2)
);
SELECT * FROM Orders;
CREATE TABLE Books (
    Book_ID INT PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price DECIMAL(8, 2),
    Stock INT
);
SELECT * FROM Books;


CREATE TABLE Customers (
    Customer_ID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(50)
);
SELECT * FROM Customers;

-- Select all books that belong to the Fiction genre
SELECT *
FROM Books
WHERE Genre = 'Fiction';


-- Select all books published after the year 1950
SELECT *
FROM Books
WHERE Published_Year > 1950;

-- List all customer from the canada
select  *
from customers wher

-- Retrieve all unique book genres from the Books table
SELECT DISTINCT Genre
FROM Books;

-- Select the 4 books with the lowest stock, sorted in ascending order
SELECT *
FROM Books
ORDER BY Stock ASC
LIMIT 4;


-- Calculate the total revenue from all orders
SELECT SUM(Total_Amount) AS Revenue
FROM Orders;


SELECT *
FROM Orders
WHERE order_date BETWEEN '2023-11-01' AND '2023-11-30';

SELECT SUM(Stock) AS Total_Stock
FROM Books;


SELECT *
FROM Books
ORDER BY Price DESC
LIMIT 1;

select * from orders where quantity>2;


select * from orders where total_amount>20;


select distinct genre from Books;

select sum(total_amount) as Revenue from orders;


select * from orders;

select B.Genre,sum(O.quantity) as Total_book_sold from orders O
join Books B on O.book_id=B.book_id
group by B.Genre;

select avg(price) as Average_price from Books where genre='Fantasy';

select customer_id,count(Order_id) as order_count
from orders
group by customer_id
having count(order_id)>=2;


select o.customer_id,c.name,count(o.Order_id) as order_count
from orders o
join customers c on o.customer_id=c.customer_id
group by o.customer_id,c.name
having count(order_id)>=2;


 select Book_id,count(order_id) as order_count
 from orders group by Book_id
 order by order_count desc limit 1;


 select * from Books where genre='Fantasy'
 order by price desc limit 4;

 select b.author,sum(o.quantity) as Total_Boooks_sold from orders o join books b on o.book_id=b.book_id group by b.Author;

select distinct c.city,total_amount
from orders o
join customers c on  o.customer_id=c.customer_id
where o.total_amount > 300;

select c.customer_id,c.name,sum(o.total_amount) as Total_spent 
from orders o
join customers c on o.customer_id=c.customer_id
GROUP BY c.customer_id, c.name
order by Total_spent desc limit 2;



