--This assignment will test your ability to use LEFT JOIN, join multiple tables,
--write queries with GROUP BY and HAVING, and design a normalized database schema.


-- Create Author table
CREATE TABLE Author (
    AuthorID INT PRIMARY KEY,
    AuthorName VARCHAR(100) NOT NULL,
    Country VARCHAR(50) NULL
);

-- Create Publisher table
CREATE TABLE Publisher (
    PublisherID INT PRIMARY KEY,
    PublisherName VARCHAR(100) NOT NULL UNIQUE,
    City VARCHAR(50) NOT NULL
);

-- Create Book table with Foreign Keys
CREATE TABLE Book (
    BookID INT PRIMARY KEY,
    Title VARCHAR(200) NOT NULL,
    AuthorID INT NOT NULL,
    PublisherID INT NOT NULL,
    Price DECIMAL(8, 2) NOT NULL,
    PublicationYear INT NOT NULL,
    FOREIGN KEY (AuthorID) REFERENCES Author(AuthorID),
    FOREIGN KEY (PublisherID) REFERENCES Publisher(PublisherID)
);

-- Insert into Author
INSERT INTO Author (AuthorID, AuthorName, Country)
VALUES
(1, 'Chetan Bhagat', 'India'),
(2, 'Arundhati Roy', 'India'),
(3, 'Amish Tripathi', 'India'),
(4, 'Ruskin Bond', 'India'),
(5, 'Jhumpa Lahiri', 'India'),
(6, 'Paulo Coelho', 'Brazil'),
(7, 'Sudha Murty', 'India'),
(8, 'Vikram Seth', 'India'),
(9, 'Kiran Desai', 'India'); -- Author with no books

-- Insert into Publisher
INSERT INTO Publisher (PublisherID, PublisherName, City)
VALUES
(1, 'Rupa Publications', 'New Delhi'),
(2, 'Penguin India', 'Gurugram'),
(3, 'HarperCollins India', 'Noida'),
(4, 'Aleph Book Company', 'New Delhi'),
(5, 'Westland', 'Chennai');

-- Insert into Book
INSERT INTO Book (BookID, Title, AuthorID, PublisherID, Price, PublicationYear)
VALUES
(101, 'Five Point Someone', 1, 1, 250.00, 2004),
(102, 'The God of Small Things', 2, 2, 350.00, 1997),
(103, 'Immortals of Meluha', 3, 3, 300.00, 2010),
(104, 'The Blue Umbrella', 4, 1, 180.00, 1980),
(105, 'The Lowland', 5, 2, 400.00, 2013),
(106, 'Revolution 2020', 1, 1, 275.00, 2011),
(107, 'Sita: Warrior of Mithila', 3, 3, 320.00, 2017),
(108, 'The Room on the Roof', 4, 4, 200.00, 1956),
(109, 'A Suitable Boy', 8, 2, 600.00, 1993),
(110, 'Scion of Ikshvaku', 3, 5, 350.00, 2015),
(111, 'Wise and Otherwise', 7, 2, 210.00, 2002),
(112, '2 States', 1, 1, 260.00, 2009);


-----PART_A---------

--1.List all books with their authors.

select Book.Title,Author.AuthorName
from Book
join Author
on Book.AuthorID = Author.AuthorID

--2.List all books with their publishers.

select Book.Title,Publisher.PublisherName
from Book
join Publisher
on Book.PublisherID = Publisher.PublisherID


--3.List all books with their authors and publishers.

select Book.Title,Author.AuthorName,Publisher.PublisherName
from Book
join Author
on Book.AuthorID = Author.AuthorID
join Publisher
on Book.PublisherID = Publisher.PublisherID


--4.List all books published after 2010 with their authors and publisher and price.

select Book.Title,Author.AuthorName,Publisher.PublisherName,Book.Price
from Book
join Author
on Book.AuthorID = Author.AuthorID
join Publisher
on Book.PublisherID = Publisher.PublisherID
where Book.PublicationYear > '2010'


--5.List all authors and the number of books they have written.

select Author.AuthorName,COUNT(BookID) as NoOfBooks
from Book
join Author
on Book.AuthorID = Author.AuthorID
group by Author.AuthorName


--6.List all publishers and the total price of books they have published.

select Publisher.PublisherName,SUM(Book.Price) as TotalPrice
from Book
join Publisher
on Book.PublisherID = Publisher.PublisherID
group by Publisher.PublisherName


--7.List authors who have not written any books.

select Author.AuthorName
from Author
left join Book
on Author.AuthorID = Book.AuthorID
where Book.AuthorID is null


--8.Display total number of Books and Average Price of every Author.

select Author.AuthorName,COUNT(Book.BookID) as TotalBooks,AVG(Book.Price) as AvgPrice
from Book
join Author
on Book.AuthorID = Author.AuthorID
group by Author.AuthorName


--9.lists each publisher along with the total number of books they have published, sorted from highest to lowest.

select Publisher.PublisherName,COUNT(BookID) as TotalNoOfBooks
from Publisher
join Book
on Publisher.PublisherID = Book.PublisherID
group by Publisher.PublisherName
order by COUNT(BookID) DESC


--10.Display number of books published each year.

select distinct PublicationYear,COUNT(BookID) as NumberOfBooks
from Book
group by PublicationYear





---------PART_B------------


--1.List the publishers whose total book prices exceed 500, ordered by the total price.

select Publisher.PublisherName,SUM(Book.Price) TotalPrice
from Book
join Publisher
on Book.PublisherID = Publisher.PublisherID
group by PublisherName
having SUM(Book.Price) > 500    
order by SUM(Book.Price)


--2.List most expensive book for each author, sort it with the highest price.

select Author.AuthorName,Book.Title,MAX(Book.Price) as Price
from Book
join Author
on Book.AuthorID = Author.AuthorID
group by Book.Title,Author.AuthorName
order by MAX(Book.Price) DESC




---------------------PART-C------------------------------

--This final part is a design and query challenge.

--1. Create Table Schema Your first task is to create the database structure.
--Implement the following 6-table schema.
--You must define all Primary Key, Foreign Key, and other constraints necessary to make the database functional and maintain data integrity.

-- COUNTRY
CREATE TABLE Country (
    Cid INT PRIMARY KEY,
    Cname VARCHAR(100) NOT NULL
);

-- STATE
CREATE TABLE State (
    Sid INT PRIMARY KEY,
    Sname VARCHAR(100) NOT NULL,
    Cid INT NOT NULL,
    FOREIGN KEY (Cid) REFERENCES Country(Cid)
);

-- DISTRICT
CREATE TABLE District (
    Did INT PRIMARY KEY,
    Dname VARCHAR(100) NOT NULL,
    Sid INT NOT NULL,
    FOREIGN KEY (Sid) REFERENCES State(Sid)
);

-- DEPARTMENT
CREATE TABLE Dept_info (
    Did INT PRIMARY KEY,
    Dname VARCHAR(100) NOT NULL
);

-- CITY
CREATE TABLE City_info (
    Cid INT PRIMARY KEY,
    Cname VARCHAR(100) NOT NULL,
    Did INT NOT NULL,
    FOREIGN KEY (Did) REFERENCES District(Did)
);

-- EMPLOYEE
CREATE TABLE Emp_info (
    Eid INT PRIMARY KEY,
    Ename VARCHAR(100) NOT NULL,
    Did INT NOT NULL,   -- department id
    Cid INT NOT NULL,   -- city id
    Salary DECIMAL(10,2) NOT NULL,
    Experience INT NOT NULL,
    FOREIGN KEY (Did) REFERENCES Dept_info(Did),
    FOREIGN KEY (Cid) REFERENCES City_info(Cid)
);



--2.Insert Data & Test Validation Once your tables are created, perform the following:

--Insert 5 valid records into each of the 6 tables.
--After inserting valid data, write and execute at least one INSERT statement that violates a foreign key constraint you set up.
--Observe and understand the error message produced by the database.

INSERT INTO Country VALUES
(1,'India'),
(2,'USA'),
(3,'Canada'),
(4,'Japan'),
(5,'Australia');


INSERT INTO State VALUES
(1,'Gujarat',1),
(2,'Maharashtra',1),
(3,'California',2),
(4,'Ontario',3),
(5,'Tokyo',4);


INSERT INTO District VALUES
(1,'Rajkot',1),
(2,'Ahmedabad',1),
(3,'Mumbai',2),
(4,'Los Angeles',3),
(5,'Toronto',4);


INSERT INTO Dept_info VALUES
(1,'IT'),
(2,'HR'),
(3,'Sales'),
(4,'Finance'),
(5,'Marketing');


INSERT INTO City_info VALUES
(1,'Rajkot',1),
(2,'Ahmedabad',2),
(3,'Bandra',3),
(4,'Santa Monica',4),
(5,'Toronto City',5);


INSERT INTO Emp_info VALUES
(1,'Anil Sharma',1,1,80000,5),
(2,'Priya Singh',2,3,65000,3),
(3,'Rajesh Kumar',3,2,70000,4),
(4,'Meena Patel',1,1,82000,6),
(5,'Suresh Desai',4,4,95000,8);




--3.Display Full Employee Report Write a single SQL query that joins all necessary tables to produce a report showing the following details for every employee:

SELECT 
    E.Ename AS EmpName,
    D.Dname AS DeptName,
    E.Salary,
    E.Experience,
    CI.Cname AS CityName,
    DT.Dname AS DistrictName,
    S.Sname AS StateName,
    C.Cname AS CountryName
FROM Emp_info E
JOIN Dept_info D ON E.Did = D.Did
JOIN City_info CI ON E.Cid = CI.Cid
JOIN District DT ON CI.Did = DT.Did
JOIN State S ON DT.Sid = S.Sid
JOIN Country C ON S.Cid = C.Cid;
