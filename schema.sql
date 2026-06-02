//Create a Database

CREATE DATABASE CompanyDB;
GO

USE CompanyDB;
GO

//Create a Sample Table

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    Department VARCHAR(50),
    Salary INT,
    City VARCHAR(50)
);

//Insert Sample Data

INSERT INTO Employees VALUES
(1, 'Naresh', 'IT', 50000, 'Hyderabad'),
(2, 'Ravi', 'HR', 40000, 'Mumbai'),
(3, 'Priya', 'IT', 60000, 'Chennai'),
(4, 'Anu', 'Finance', 55000, 'Hyderabad'),
(5, 'Kiran', 'IT', 70000, 'Bangalore');

//Task Queries
//1. SELECT
SELECT * FROM Employees;

//2. SELECT Specific Columns

SELECT EmployeeName, Salary
FROM Employees;

//3. WHERE Clause

SELECT *
FROM Employees
WHERE Department = 'IT';

//4. AND Operator
SELECT *
FROM Employees
WHERE Department = 'IT'
AND Salary > 55000;

//5. OR Operator
SELECT *
FROM Employees
WHERE City = 'Hyderabad'
OR City = 'Mumbai';

//6. LIKE Operator
SELECT *
FROM Employees
WHERE EmployeeName LIKE '%a%';

//7. BETWEEN Operator
SELECT *
FROM Employees
WHERE Salary BETWEEN 45000 AND 65000;

//8. ORDER BY Ascending
SELECT *
FROM Employees
ORDER BY Salary;

//9. ORDER BY Descending
SELECT *
FROM Employees
ORDER BY Salary DESC;

//10. LIMIT Rows (SQL Server uses TOP)
SELECT TOP 3 *
FROM Employees;

//11. DISTINCT
SELECT DISTINCT Department
FROM Employees;

//12. Alias
SELECT EmployeeName AS Name,
       Salary AS MonthlySalary
FROM Employees;
