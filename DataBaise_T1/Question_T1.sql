CREATE DATABASE Question_T1
-- 1:Create a table named "Create a table named "Employees"--with columns for ID (integer), Name (varchar), and Salary (decimal)." with columns for ID (integer), Name (varchar), and Salary (decimal).
use Question_T1
go
CREATE TABLE Employeees(ID int ,Name varchar (50),Salary decimal);
--2:Add a new column named "Department" to the "Employees" table with data type varchar(50).
ALTER TABLE[dbo].[Employeees] ADD Department varchar
--3:Remove the "Salary" column from the "Employees" table.
ALTER TABLE [dbo].[Employeees] DROP COLUMN [Salary]
--4:Rename the "Department" column in the "Employees" table to "DeptName".
EXEC SP_RENAME 'Employees.Department' ,DeptName
--5:Create a new table called "Projects" with columns for ProjectID (integer) and ProjectName (varchar).
CREATE TABLE Projects(ProjectID INT, ProjectName VARCHAR );
--6:Add a primary key constraint to the "Employees" table for the "ID" column
ALTER TABLE [dbo].[Employeees] ALTER COLUMN ID INT NOT NULL
ALTER TABLE [dbo].[Employeees] ADD CONSTRAINT PK_Employees PRIMARY KEY (ID);
--7:Add a unique constraint to the "Name" column in the "Employees" table.
ALTER TABLE [dbo].[Employeees] ALTER COLUMN Name varchar(50) NOT NULL
ALTER TABLE [dbo].[Employeees] ADD CONSTRAINT UQ_Employees_Name unique(Name); 
--8:Create a table named "Customers" with columns for --CustomerID (integer), FirstName (varchar), LastName (varchar), and Email (varchar), and Status (varchar).
CREATE TABLE Customers(Customerid INT,FirstName varchar(50),LastName varchar(50),Email varchar(20), Status varchar(30)  );
--9:Add a unique constraint to the combination of "FirstName" and "LastName" columns in the "Customers" table.
ALTER TABLE [dbo].[Customers] ALTER COLUMN FirstName varchar(50)  NOT NULL
ALTER TABLE [dbo].[Customers] ALTER COLUMN LastName varchar(50)  NOT NULL
ALTER TABLE [dbo].[Customers]ADD CONSTRAINT UQ_Customers_Name UNIQUE (FirstName, LastName);
--10:Create a table named "Orders" with columns for OrderID (integer), CustomerID (integer), OrderDate (datetime), and TotalAmount (decimal).
CREATE TABLE Orders(OrderID int, CustomerID int, OrderDate datetime,  TotalAmount decimal);
--11:Add a check constraint to the "TotalAmount" column in the "Orders" table to ensure that it is greater than zero.
ALTER TABLE [dbo].[Orders]ADD CONSTRAINT CK_Orders_TotalAmount CHECK(TotalAmount>0); 
--12:Create a schema named "Sales" and move the "Orders" table into this schema.
USE Question_T1; GO CREATE SCHEMA Sales; GO ALTER SCHEMA Sales TRANSFER dbo.Orders;
--13:Rename the "Orders" table to "SalesOrders."
USE Question_T1; GO EXEC SP_RENAME 'Sales.Orders', 'SalesOrders';

-- '<<<<<<<<<<<<<<<<<<<<Data Manipulation Questions>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>

--1:Select all columns from the "Employees" table.
SELECT * FROM[dbo].[Employeees];
--2:Select only the "Name" and "Salary" columns from the "Employees" table.
SELECT Name ,Salary  FROM [dbo].[Employeees] ;
--3:Select distinct values of the "DeptName" column from the "Employees" table.
SELECT DISTINCT [Department] FROM [dbo].[Employeees]
--4:Select the top 5 records from the "Employees" table.
SELECT TOP 5* FROM [dbo].[Employeees];
--5:Select all records from the "Employees" table, ordered by the "Salary" column in descending order.
SELECT  * FROM[dbo].[Employeees] order by Salary;
ALTER TABLE [dbo].[Employeees] ALTER COLUMN [Department] VARCHAR (50)
INSERT INTO [dbo].[Employeees] SELECT * FROM [dbo].[MOCK_DATA];
--6:Select the first 10 records from the "Employees" table, starting from the third record.
SELECT * FROM Employeees ORDER BY ID OFFSET 2 ROWS FETCH NEXT 10 ROWS ONLY;
--7:Select the average salary from the "Employees" table. (search on it)
SELECT AVG (Salary) FROM [dbo].[Employeees] Avrage_Salary;
--8:Select the maximum and minimum salaries from the "Employees" table. (search on it)
SELECT MAX(Salary) FROM [dbo].[Employeees] Max_Salary;
SELECT MIN(Salary) FROM [dbo].[Employeees] Man_Salary;
--9:Select the top 3 highest salaries from the "Employees" table.
SELECT TOP 3 * FROM [dbo].[Employeees] top3_Salary ORDER BY (SALARY)DESC ;
--10:Select all records from the "Employees" table, ordered by "Name" in ascending order.
SELECT * FROM [dbo].[Employeees]  ORDER BY (Name) ;
--11:elect the first 5 records from the "Employees" table, starting from the second record, ordered by "Salary" in descending order.
SELECT * FROM Employeees ORDER BY ID DESC OFFSET 1 ROWS FETCH NEXT 5 ROWS ONLY;
--12:Select the sum of all salaries from the "Employees" table. (search on it)
SELECT SUM (Salary) FROM [dbo].[Employeees];
--13:Select records from the "Employees" table where the "Salary" is between 40000 and 60000, ordered by "Salary" in ascending order.
SELECT *FROM [dbo].[Employeees] WHERE (Salary) BETWEEN 4000 AND 6000 ORDER BY (Salary)ASC; 



