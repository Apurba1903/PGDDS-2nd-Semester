-- CREATE DATABASE
CREATE DATABASE Employee_Payroll_Management_System;


-- USE DATABASE
USE Employee_Payroll_Management_System;



-- CREATE TABLES

-- Departments Table
CREATE TABLE Departments (
    DepartmentID INT AUTO_INCREMENT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL,
    Location VARCHAR(100)
);


-- Employees Table
CREATE TABLE Employees (
    EmployeeID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    DepartmentID INT NOT NULL,
    HireDate DATE NOT NULL DEFAULT (CURRENT_DATE),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);


-- Payroll Table
CREATE TABLE Payroll (
    PayrollID INT AUTO_INCREMENT PRIMARY KEY,
    EmployeeID INT NOT NULL,
    BasicSalary DECIMAL(10,2) NOT NULL,
    Bonus DECIMAL(10,2) DEFAULT 0,
    MonthYear VARCHAR(20) NOT NULL,
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);



-- INSERT DATA

-- Departments
INSERT INTO Departments (DepartmentName, Location) VALUES
('HR', 'Dhaka'), 
('Finance', 'Dhaka'), 
('IT', 'Chittagong'),
('Marketing', 'Khulna'), 
('Operations', 'Sylhet'), 
('Sales', 'Dhaka'),
('Support', 'Barishal'), 
('Legal', 'Dhaka'), 
('R&D', 'Rajshahi'),
('Administration', 'Dhaka');


-- Employees
INSERT INTO Employees (FirstName, LastName, DepartmentID, HireDate) VALUES
('Apurba', 'Halder', 1, '2020-01-10'),
('Asik', 'Kadir', 2, '2021-03-12'),
('Sourav', 'Das', 3, '2019-07-18'),
('Shahadat', 'Hossain', 4, '2022-01-05'),
('Nawsi', 'Shubayer', 5, '2023-02-01'),
('Tanvir', 'Rahman', 6, '2021-11-21'),
('Quazi', 'Islam', 7, '2020-09-09'),
('Mamun', 'Khan', 8, '2018-04-15'),
('Rafi', 'Chowdhury', 9, '2019-06-30'),
('Tania', 'Begum', 10, '2022-08-22');


-- Payroll
INSERT INTO Payroll (EmployeeID, BasicSalary, Bonus, MonthYear) VALUES
(1, 30000, 5000, 'Jan-2024'),
(2, 45000, 7000, 'Jan-2024'),
(3, 55000, 4000, 'Jan-2024'),
(4, 38000, 3000, 'Jan-2024'),
(5, 28000, 2000, 'Jan-2024'),
(6, 60000, 8000, 'Jan-2024'),
(7, 32000, 3000, 'Jan-2024'),
(8, 50000, 6000, 'Jan-2024'),
(9, 42000, 5000, 'Jan-2024'),
(10, 35000, 3500, 'Jan-2024');



-- REQUIRED SQL QUERIES

-- SELECT
SELECT * FROM payroll;

-- WHERE
SELECT * FROM Employees WHERE DepartmentID = 3;

-- Multiple Conditions
SELECT * FROM Employees 
WHERE DepartmentID = 3 AND HireDate > '2020-01-01';

-- ORDER BY
SELECT * FROM Employees ORDER BY HireDate DESC;

-- DISTINCT
SELECT DISTINCT DepartmentID FROM Employees;

-- LIMIT
SELECT * FROM Payroll ORDER BY BasicSalary DESC LIMIT 5;

-- GROUP BY
SELECT DepartmentID, COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY DepartmentID;

-- HAVING
SELECT DepartmentID, COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY DepartmentID
HAVING COUNT(*) > 1;

-- INNER JOIN
SELECT E.FirstName, E.LastName, D.DepartmentName
FROM Employees E
INNER JOIN Departments D ON E.DepartmentID = D.DepartmentID;

-- LEFT JOIN
SELECT E.FirstName, E.LastName, P.BasicSalary
FROM Employees E
LEFT JOIN Payroll P ON E.EmployeeID = P.EmployeeID;

-- RIGHT JOIN
SELECT D.DepartmentName, E.FirstName, E.LastName
FROM Employees E
RIGHT JOIN Departments D ON E.DepartmentID = D.DepartmentID;

-- UNION
SELECT FirstName AS Name FROM Employees
UNION
SELECT DepartmentName FROM Departments;

-- CASE
SELECT EmployeeID, BasicSalary,
       CASE 
           WHEN BasicSalary >= 50000 THEN 'High Salary'
           WHEN BasicSalary >= 35000 THEN 'Medium Salary'
           ELSE 'Low Salary'
       END AS SalaryCategory
FROM Payroll;

-- ISNULL() → IFNULL()
SELECT 
    P.EmployeeID,
    E.FirstName,
    IFNULL(P.Bonus, 0) AS BonusValue
FROM Payroll P
INNER JOIN Employees E 
    ON P.EmployeeID = E.EmployeeID;


-- EXCEPT → MySQL uses MINUS via LEFT JOIN
SELECT  E.FirstName,  E.EmployeeID
FROM Employees E
LEFT JOIN Payroll P ON E.EmployeeID = P.EmployeeID
WHERE P.EmployeeID IS NULL;


-- STORED PROCEDURE

DELIMITER $$

CREATE PROCEDURE GetEmployeePayroll(IN emp_id INT)
BEGIN
    SELECT E.FirstName, E.LastName, D.DepartmentName, 
           P.BasicSalary, P.Bonus, P.MonthYear
    FROM Employees E
    INNER JOIN Payroll P ON E.EmployeeID = P.EmployeeID
    INNER JOIN Departments D ON E.DepartmentID = D.DepartmentID
    WHERE E.EmployeeID = emp_id;
END$$

DELIMITER ;

-- Execute Stored Procedure
CALL GetEmployeePayroll(1);



