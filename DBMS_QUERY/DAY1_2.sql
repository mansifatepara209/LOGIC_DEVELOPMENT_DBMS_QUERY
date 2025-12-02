

--Day 1, Part 2: SQL JOIN Assignment 


-- Create the DEPT table first, as PERSON depends on it
CREATE TABLE DEPT (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL UNIQUE,
    DepartmentCode VARCHAR(50) NOT NULL UNIQUE,
    Location VARCHAR(50) NOT NULL
);


-- Insert data into the DEPT table
INSERT INTO DEPT (DepartmentID, DepartmentName, DepartmentCode, Location)
VALUES
(1, 'Admin', 'Adm', 'A-Block'),
(2, 'Computer', 'CE', 'C-Block'),
(3, 'Civil', 'CI', 'G-Block'),
(4, 'Electrical', 'EE', 'E-Block'),
(5, 'Mechanical', 'ME', 'B-Block'),
(6, 'Marketing', 'Mkt', 'F-Block'),
(7, 'Accounts', 'Acc', 'A-Block');


-- Create the PERSON table with a Foreign Key
CREATE TABLE PERSON (
    PersonID INT PRIMARY KEY,
    PersonName VARCHAR(100) NOT NULL,
    DepartmentID INT,
    Salary DECIMAL(8, 2) NOT NULL,
    JoiningDate DATE NOT NULL,
    City VARCHAR(100) NOT NULL,
    FOREIGN KEY (DepartmentID) REFERENCES DEPT(DepartmentID)
);




-- Insert data into the PERSON table
INSERT INTO PERSON (PersonID, PersonName, DepartmentID, Salary, JoiningDate, City)
VALUES
(101, 'Rahul Tripathi', 2, 56000.00, '2000-01-01', 'Rajkot'),
(102, 'Hardik Pandya', 3, 18000.00, '2001-09-25', 'Ahmedabad'),
(103, 'Bhavin Kanani', 4, 25000.00, '2000-05-14', 'Baroda'),
(104, 'Bhoomi Vaishnav', 1, 39000.00, '2005-02-08', 'Rajkot'),
(105, 'Rohit Topiya', 2, 17000.00, '2001-07-23', 'Jamnagar'),
(106, 'Priya Menpara', NULL, 9000.00, '2000-10-18', 'Ahmedabad'),
(107, 'Neha Sharma', 2, 34000.00, '2002-12-25', 'Rajkot'),
(108, 'Nayan Goswami', 3, 25000.00, '2001-07-01', 'Rajkot'),
(109, 'Mehul Bhundiya', 4, 13500.00, '2005-01-09', 'Baroda'),
(110, 'Mohit Maru', 5, 14000.00, '2000-05-25', 'Jamnagar'),
(111, 'Alok Nath', 2, 36000.00, '2003-03-15', 'Ahmedabad'),
(112, 'Seema Jain', 3, 28000.00, '2002-06-18', 'Baroda'),
(113, 'Karan Singh', 1, 41000.00, '2004-11-30', 'Rajkot'),
(114, 'Riya Gupta', 5, 16000.00, '2001-02-12', 'Ahmedabad'),
(115, 'Suresh Patel', 7, 32000.00, '2003-08-20', 'Jamnagar'),
(116, 'Meena Kumari', 7, 30000.00, '2004-01-01', 'Rajkot'),
(117, 'Vikram Batra', NULL, 11000.00, '2005-04-05', 'Baroda');





-------------------------------PART_A---------------------------------


--1.Combine information from Person and Department table using cross join or Cartesian product.

select *
from Person
cross join Department


--2.Find all persons with their department name

select PERSON.PersonName,DEPT.DepartmentName
from PERSON
join DEPT
on PERSON.DepartmentID = DEPT.DepartmentID


--3.Find all persons with their department name & code.

select PERSON.PersonName,DEPT.DepartmentName,DEPT.DepartmentCode
from PERSON
join DEPT
on PERSON.DepartmentID = DEPT.DepartmentID


--4.Find all persons with their department code and location

select PERSON.PersonName,DEPT.DepartmentCode,DEPT.Location
from PERSON
join DEPT
on PERSON.DepartmentID = DEPT.DepartmentID


--5.Find the detail of the person who belongs to Mechanical department.

select *
from PERSON
join DEPT
on PERSON.DepartmentID = DEPT.DepartmentID
where DEPT.DepartmentName = 'Mechanical'


--6.Final person’s name, department code and salary who lives in Ahmedabad city.

select PERSON.PersonName,DEPT.DepartmentCode,Person.Salary
from PERSON
join DEPT
on PERSON.DepartmentID = DEPT.DepartmentID
where PERSON.City = 'Ahmedabad'


--7.Find the person's name whose department is in C-Block. 

select Person.PersonName
from PERSON
join DEPT
on PERSON.DepartmentID = DEPT.DepartmentID
where DEPT.Location = 'C-Block'


--8.Retrieve person name, salary & department name who belongs to Jamnagar city.

select PERSON.PersonName,Person.Salary,DEPT.DepartmentName
from PERSON
join DEPT
on PERSON.DepartmentID = DEPT.DepartmentID
where PERSON.City = 'Jamnagar'


--9.Retrieve person’s detail who joined the Civil department after 1-Aug-2001.

select *
from PERSON
join DEPT
on PERSON.DepartmentID = DEPT.DepartmentID
where DEPT.DepartmentName = 'Civil' and Person.JoiningDate > '2001-08-01'


--10.Display all the person's name with the department whose joining date difference with the current date is more than 365 days

select PERSON.PersonName,DEPT.DepartmentName
from PERSON
join DEPT
on PERSON.DepartmentID = DEPT.DepartmentID
where DATEDIFF(DAY, Person.JoiningDate, GETDATE()) > 365


--11.Find department wise person counts.

select DEPT.DepartmentName, COUNT(Person.PersonID) AS PersonCount
from DEPT
left join PERSON  ON Person.DepartmentID = DEPT.DepartmentID
group by DEPT.DepartmentName
having COUNT(Person.PersonID) > 0

--12.Give department wise maximum & minimum salary with department name.

select DEPT.DepartmentName,MAX(Salary) as MaxSal,MIN(Salary) as MinSal
from DEPT
join PERSON
on DEPT.DepartmentID = PERSON.DepartmentID
group by DEPT.DepartmentName


--13.Find city wise total, average, maximum and minimum salary.

select City,SUM(Salary) as TotalSal,AVG(Salary) as AvgSal,MAX(Salary) as MaxSal,MIN(Salary) as MinSal
from PERSON
group by City


--14.Find the average salary of a person who belongs to Ahmedabad city.

select AVG(Salary) as AvgSalary_Ahmedabad 
from PERSON
where City = 'Ahmedabad'


--15.Produce Output Like: <PersonName> lives in <City> and works in <DepartmentName> Department.

select 
    CONCAT(
        PERSON.PersonName, ' lives in ', PERSON.City, 
        ' and works in ', DEPT.DepartmentName, ' Department.'
    ) AS PersonDetails
from Person
join DEPT
on PERSON.DepartmentID = DEPT.DepartmentID





--------------------Part – B-----------------------


--1.Produce Output Like: <PersonName> earns <Salary> from <DepartmentName> department monthly.

select CONCAT(
            PERSON.PersonName, 'earns', PERSON.Salary, 'from', DEPT.DepartmentName, 'department monthly. ')
from PERSON
join DEPT
on PERSON.DepartmentID = DEPT.DepartmentID


--2.Find city & department wise total, average & maximum salaries.

select PERSON.City,DEPT.DepartmentName,SUM(Salary) as TotalSal,AVG(Salary) as AvgSal,MAX(Salary) as MaxSal,MIN(Salary) as MinSal
from PERSON
join DEPT
on PERSON.DepartmentID = DEPT.DepartmentID
group by PERSON.City,DEPT.DepartmentName


--3.Find all persons who do not belong to any department.

select *
from PERSON
left join DEPT
on PERSON.DepartmentID = DEPT.DepartmentID
where DEPT.DepartmentName is null

--4.Find all departments whose total salary is exceeding 100000.

select DEPT.DepartmentName,SUM(Salary) as TotalSal
from DEPT
join PERSON
on PERSON.DepartmentID = DEPT.DepartmentID
group by DEPT.DepartmentName
having SUM(Salary) > 100000





-----------------PART-C-------------------

--1.List all departments who have no person.

select DEPT.DepartmentName
from DEPT
left join PERSON
on PERSON.DepartmentID = DEPT.DepartmentID
where PERSON.DepartmentID is null


--2.List out department names in which more than two persons are working.

select DEPT.DepartmentName,COUNT(DEPT.DepartmentID) as PersonCount
from DEPT
join PERSON
on PERSON.DepartmentID = DEPT.DepartmentID
group by DEPT.DepartmentName
having COUNT(DEPT.DepartmentID) > 2


--3.Give a 10% increment in the computer department employee’s salary. (Use Update).

--This is an UPDATE query.
--To verify your work, run a SELECT query on the PERSON table for the 'Computer' department before and after your UPDATE.

--before update
select PERSON.PersonName,PERSON.Salary
from PERSON
join DEPT
on PERSON.DepartmentID = DEPT.DepartmentID
where DepartmentName = 'Computer'

--update salary with 10% increment
update PERSON
set Salary = Salary + 0.1 * Salary
from PERSON
join DEPT
on PERSON.DepartmentID = DEPT.DepartmentID
where DepartmentName = 'Computer'

--after update
select PERSON.PersonName,PERSON.Salary
from PERSON
join DEPT
on PERSON.DepartmentID = DEPT.DepartmentID
where DepartmentName = 'Computer'