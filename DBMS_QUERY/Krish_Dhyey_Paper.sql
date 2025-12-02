
--Krish_Dhyey_Paper

--Vehicle Rental System – SQL Assignment



-- =========================================
-- 1. TABLE CREATION
-- =========================================

-- CATEGORY table
CREATE TABLE CATEGORY (
CategoryID INT IDENTITY(1,1) PRIMARY KEY,
CategoryName VARCHAR(100) NOT NULL UNIQUE
);



-- BRANCH table
CREATE TABLE BRANCH (
BranchID INT IDENTITY(1,1) PRIMARY KEY,
BranchName VARCHAR(100) NOT NULL,
City VARCHAR(100) NOT NULL
);



-- CUSTOMER table
CREATE TABLE CUSTOMER (
CustomerID INT IDENTITY(1,1) PRIMARY KEY,
Name VARCHAR(150) NOT NULL,
Phone VARCHAR(15) NOT NULL UNIQUE,
City VARCHAR(100) NOT NULL
);




-- VEHICLE table
CREATE TABLE VEHICLE (
VehicleID INT IDENTITY(1,1) PRIMARY KEY,
CategoryID INT NOT NULL,
Model VARCHAR(150) NOT NULL,
DailyRate DECIMAL(10,2) NOT NULL,
Status VARCHAR(50) NOT NULL CHECK (Status IN ('Available', 'Rented',
'Maintenance')),
BranchID INT NOT NULL,
CONSTRAINT FK_Vehicle_Category
FOREIGN KEY (CategoryID) REFERENCES CATEGORY(CategoryID),
CONSTRAINT FK_Vehicle_Branch
FOREIGN KEY (BranchID) REFERENCES BRANCH(BranchID)
);



-- RENTAL table
CREATE TABLE RENTAL (
RentalID INT IDENTITY(1,1) PRIMARY KEY,
VehicleID INT NOT NULL,
CustomerID INT NOT NULL,
StartDate DATE NOT NULL,
EndDate DATE NOT NULL,
TotalAmount DECIMAL(10,2) NOT NULL CHECK (TotalAmount >= 0),
CONSTRAINT FK_Rental_Vehicle
FOREIGN KEY (VehicleID) REFERENCES VEHICLE(VehicleID),
CONSTRAINT FK_Rental_Customer
FOREIGN KEY (CustomerID) REFERENCES CUSTOMER(CustomerID)
);






-- =========================================
-- 2. INSERT DATA
-- =========================================

-- CATEGORY data
INSERT INTO CATEGORY (CategoryName) VALUES
('Sedan'), -- CategoryID = 1
('SUV'), -- CategoryID = 2
('Truck'), -- CategoryID = 3
('Luxury'); -- CategoryID = 4



-- BRANCH data
INSERT INTO BRANCH (BranchName, City) VALUES
('Delhi Central', 'Delhi'), -- BranchID = 1
('Mumbai South', 'Mumbai'), -- BranchID = 2
('Ahmedabad Old City', 'Ahmedabad'); -- BranchID = 3



-- CUSTOMER data
INSERT INTO CUSTOMER (Name, Phone, City) VALUES
('Rohan Sharma', '9876500001', 'Delhi'), -- CustomerID = 1
('Priya Mehta', '9876500002', 'Mumbai'), -- CustomerID = 2
('Amit Patel', '9876500003', 'Ahmedabad'), -- CustomerID = 3
('Neha Singh', '9876500004', 'Delhi'), -- CustomerID = 4
('Arjun Rao', '9876500005', 'Bangalore'), -- CustomerID = 5
('Sara Khan', '9876500006', 'Mumbai'), -- CustomerID = 6
('Vivek Joshi', '9876500007', 'Delhi'), -- CustomerID = 7
('Ananya Roy', '9876500008', 'Kolkata'); -- CustomerID = 8


-- VEHICLE data
INSERT INTO VEHICLE (CategoryID, Model, DailyRate, Status, BranchID) VALUES
(1, 'Honda City', 1500.00, 'Available', 1), -- VehicleID = 1 (Sedan, Delhi)
(1, 'Hyundai Verna', 1600.00, 'Rented', 1), -- VehicleID = 2 (Sedan, Delhi)
(2, 'Toyota Fortuner', 3500.00, 'Available', 2), -- VehicleID = 3 (SUV, Mumbai)
(2, 'Mahindra XUV500', 3000.00, 'Maintenance', 3), -- VehicleID = 4 (SUV, Ahmedabad)
(3, 'Tata Ace', 2000.00, 'Available', 3), -- VehicleID = 5 (Truck, Ahmedabad)
(3, 'Ashok Leyland 1618', 2800.00, 'Rented', 2), -- VehicleID = 6 (Truck,Mumbai)
(4, 'BMW 5 Series', 7000.00, 'Available', 1), -- VehicleID = 7 (Luxury, Delhi)
(4, 'Audi A6', 6500.00, 'Rented', 2), -- VehicleID = 8 (Luxury, Mumbai)
(1, 'Maruti Dzire', 1400.00, 'Available', 3), -- VehicleID = 9 (Sedan,Ahmedabad)
(2, 'Hyundai Creta', 2500.00, 'Available', 1), -- VehicleID = 10 (SUV, Delhi)
(3, 'Eicher Pro', 2600.00, 'Available', 2), -- VehicleID = 11 (Truck, Mumbai) -- never rented
(4, 'Mercedes E-Class', 8000.00, 'Available', 3); -- VehicleID = 12 (Luxury, Ahmedabad) -- never rented


-- RENTAL data
INSERT INTO RENTAL (VehicleID, CustomerID, StartDate, EndDate, TotalAmount) VALUES
-- Rohan Sharma (Cust 1) → rents from ALL 4 categories & more than 3 vehicles
(1, 1, '2025-10-01', '2025-10-03', 4500.00), -- Honda City (Sedan)
(3, 1, '2025-10-10', '2025-10-12', 10500.00), -- Toyota Fortuner (SUV)
(5, 1, '2025-10-20', '2025-10-22', 6000.00), -- Tata Ace (Truck)
(7, 1, '2025-11-01', '2025-11-05', 35000.00), -- BMW 5 Series (Luxury)
-- Priya Mehta (Cust 2) → rents from 3 different categories
(2, 2, '2025-10-05', '2025-10-06', 3200.00), -- Hyundai Verna (Sedan)
(3, 2, '2025-11-02', '2025-11-04', 10500.00), -- Toyota Fortuner (SUV)
(8, 2, '2025-11-10', '2025-11-12', 19500.00), -- Audi A6 (Luxury)
-- Amit Patel (Cust 3) → long Truck rental
(6, 3, '2025-09-01', '2025-09-20', 56000.00), -- Ashok Leyland 1618 (Truck) 20 days
(5, 3, '2025-11-03', '2025-11-06', 8000.00), -- Tata Ace (Truck)
-- Neha Singh (Cust 4) → Sedan only
(1, 4, '2025-11-08', '2025-11-09', 3000.00), -- Honda City
(9, 4, '2025-11-15', '2025-11-16', 2800.00), -- Maruti Dzire
-- Arjun Rao (Cust 5) → 3 consecutive rentals (no gap)
(10, 5, '2025-08-01', '2025-08-04', 10000.00), -- Hyundai Creta (SUV)
(3, 5, '2025-08-05', '2025-08-08', 14000.00), -- Toyota Fortuner (SUV)
(7, 5, '2025-08-09', '2025-08-10', 14000.00), -- BMW 5 Series (Luxury)

-- Sara Khan (Cust 6)
(2, 6, '2025-11-01', '2025-11-03', 4800.00), -- Hyundai Verna
(10,6, '2025-11-20', '2025-11-22', 7500.00), -- Hyundai Creta
-- Vivek Joshi (Cust 7)
(4, 7, '2025-10-11', '2025-10-13', 9000.00), -- Mahindra XUV500 (SUV)
(8, 7, '2025-10-14', '2025-10-17', 26000.00), -- Audi A6 (Luxury)
-- Ananya Roy (Cust 8)
(9, 8, '2025-07-01', '2025-07-03', 4200.00), -- Maruti Dzire
(1, 8, '2025-10-25', '2025-10-27', 4500.00); -- Honda City




--Queries – Part A


--1.Retrieve customers who rented more than 3 vehicles.

select CUSTOMER.Name,CUSTOMER.CustomerID,COUNT(RENTAL.VehicleID) as VehicleRanted
from RENTAL
join VEHICLE
on RENTAL.VehicleID = VEHICLE.VehicleID
join CUSTOMER
on RENTAL.CustomerID = CUSTOMER.CustomerID
group by CUSTOMER.CustomerID,CUSTOMER.Name
having COUNT(RENTAL.VehicleID) > 3


--2.Display vehicles rented in the last 30 days along with customer and branch details.

select RentalID,VEHICLE.VehicleID,VEHICLE.Model,CUSTOMER.CustomerID,CUSTOMER.Name,BRANCH.BranchID,BranchName,StartDate,EndDate,TotalAmount
from CUSTOMER
join RENTAL
on CUSTOMER.CustomerID = RENTAL.CustomerID
join VEHICLE
on RENTAL.VehicleID = VEHICLE.VehicleID
join BRANCH
on VEHICLE.BranchID = BRANCH.BranchID
where DATEDIFF(DAY,StartDate,GETDATE()) < 30


--3.List customers along with the number of rentals they have completed.

select CUSTOMER.CustomerID,CUSTOMER.Name,COUNT(RENTAL.RentalID) as NumberOfRental
from CUSTOMER
join RENTAL
on CUSTOMER.CustomerID = RENTAL.CustomerID
group by CUSTOMER.CustomerID,CUSTOMER.Name


--4.Show total revenue generated for each vehicle category.

SELECT
    CATEGORY.CategoryID,
    CATEGORY.CategoryName,
    (SELECT SUM(RENTAL.TotalAmount)
     FROM RENTAL
     JOIN VEHICLE
     ON RENTAL.VehicleID = VEHICLE.VehicleID
     WHERE VEHICLE.CategoryID = CATEGORY.CategoryID
    ) AS TotalRevenue
FROM CATEGORY;



--5.Find vehicles that have never been rented.

SELECT VehicleID, Model
FROM VEHICLE
WHERE VehicleID NOT IN (SELECT VehicleID FROM RENTAL);



--6.Display customer name and total amount they have spent on rentals.

SELECT 
    CUSTOMER.CustomerID,
    CUSTOMER.Name,
    SUM(RENTAL.TotalAmount) AS TotalSpent
FROM CUSTOMER
LEFT JOIN RENTAL
    ON CUSTOMER.CustomerID = RENTAL.CustomerID
GROUP BY CUSTOMER.CustomerID, CUSTOMER.Name;


--7.List vehicles rented by customers from the same city as the branch they rented from.

SELECT 
    CUSTOMER.Name AS CustomerName,
    CUSTOMER.City AS CustomerCity,
    BRANCH.BranchName,
    BRANCH.City AS BranchCity,
    VEHICLE.Model
FROM RENTAL
JOIN CUSTOMER ON RENTAL.CustomerID = CUSTOMER.CustomerID
JOIN VEHICLE ON RENTAL.VehicleID = VEHICLE.VehicleID
JOIN BRANCH ON VEHICLE.BranchID = BRANCH.BranchID
WHERE CUSTOMER.City = BRANCH.City;


--8.Retrieve all rentals where the associated vehicle is currently marked as Available.

SELECT RENTAL.*
FROM RENTAL
JOIN VEHICLE ON RENTAL.VehicleID = VEHICLE.VehicleID
WHERE VEHICLE.Status = 'Available';


--9.Show the top 5 vehicles that generated the highest total rental revenue.

SELECT TOP 5
    VEHICLE.VehicleID,
    VEHICLE.Model,
    SUM(RENTAL.TotalAmount) AS TotalRevenue
FROM RENTAL
JOIN VEHICLE ON RENTAL.VehicleID = VEHICLE.VehicleID
GROUP BY VEHICLE.VehicleID, VEHICLE.Model
ORDER BY TotalRevenue DESC;


--10.List all categories where the average rental duration is greater than 5 days.

SELECT 
    CATEGORY.CategoryID,
    CATEGORY.CategoryName,
    AVG(DATEDIFF(DAY, RENTAL.StartDate, RENTAL.EndDate)) AS AvgDuration
FROM CATEGORY
JOIN VEHICLE ON CATEGORY.CategoryID = VEHICLE.CategoryID
JOIN RENTAL ON VEHICLE.VehicleID = RENTAL.VehicleID
GROUP BY CATEGORY.CategoryID, CATEGORY.CategoryName
HAVING AVG(DATEDIFF(DAY, RENTAL.StartDate, RENTAL.EndDate)) > 5;





-----------------PART-B----------------


--1.Find customers who rented at least one vehicle from every available vehicle category.

SELECT 
    CUSTOMER.CustomerID,
    CUSTOMER.Name
FROM CUSTOMER
JOIN RENTAL ON CUSTOMER.CustomerID = RENTAL.CustomerID
JOIN VEHICLE ON RENTAL.VehicleID = VEHICLE.VehicleID
GROUP BY CUSTOMER.CustomerID, CUSTOMER.Name
HAVING COUNT(DISTINCT VEHICLE.CategoryID) = 
       (SELECT COUNT(*) FROM CATEGORY);


--2.Identify all vehicles that were rented by customers who also rented 3 or more different vehicle categories.

SELECT DISTINCT VEHICLE.VehicleID, VEHICLE.Model
FROM VEHICLE
JOIN RENTAL ON VEHICLE.VehicleID = RENTAL.VehicleID
WHERE RENTAL.CustomerID IN (
    SELECT CustomerID
    FROM RENTAL
    JOIN VEHICLE ON RENTAL.VehicleID = VEHICLE.VehicleID
    GROUP BY CustomerID
    HAVING COUNT(DISTINCT CategoryID) >= 3
);



--3.Retrieve customers whose total rental amount is higher than the combined rental revenue of all
--customers from a given city.

SELECT 
    CUSTOMER.CustomerID,
    CUSTOMER.Name,
    SUM(RENTAL.TotalAmount) AS TotalSpent
FROM CUSTOMER
JOIN RENTAL ON CUSTOMER.CustomerID = RENTAL.CustomerID
GROUP BY CUSTOMER.CustomerID, CUSTOMER.Name
HAVING SUM(RENTAL.TotalAmount) >
(
    SELECT SUM(RENTAL.TotalAmount)
    FROM CUSTOMER
    JOIN RENTAL ON CUSTOMER.CustomerID = RENTAL.CustomerID
    WHERE CUSTOMER.City = 'Delhi'
);


--4.Identify customers who rented vehicles consecutively without any gap.






--5.Determine the vehicle model that contributed the highest revenue inside each category.













































WITH RevenueByVehicle AS (
    SELECT 
        C.CategoryID,
        C.CategoryName,
        V.VehicleID,
        V.Model,
        SUM(R.TotalAmount) AS TotalRevenue,
        ROW_NUMBER() OVER(
            PARTITION BY C.CategoryID
            ORDER BY SUM(R.TotalAmount) DESC
        ) AS rn
    FROM CATEGORY C
    JOIN VEHICLE V ON C.CategoryID = V.CategoryID
    LEFT JOIN RENTAL R ON V.VehicleID = R.VehicleID
    GROUP BY C.CategoryID, C.CategoryName, V.VehicleID, V.Model
)
SELECT CategoryID, CategoryName, VehicleID, Model, TotalRevenue
FROM RevenueByVehicle
WHERE rn = 1;
