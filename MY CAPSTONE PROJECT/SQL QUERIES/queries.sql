
--- Creating Database employee
CREATE database employee;
use employee;
CREATE table employees_performance (
EmployeeID INT auto_increment primary key,
EmployeeName VARCHAR (50),
Region VARCHAR (50),
SalesTarget INT,
ActualSales INT,
BonusEligibility VARCHAR (10)
);

--- Inserting information into the table
INSERT into employees_performance (EmployeeID, EmployeeName, Region, SalesTarget, ActualSales, BonusEligibility) VALUES ( 201, 'John Doe', 'North', 1500, 2500, 'Yes');
INSERT into employees_performance (EmployeeID, EmployeeName, Region, SalesTarget, ActualSales, BonusEligibility) VALUES ( 202, 'Jane Smith', 'South', 2000, 1800, 'No');
INSERT into employees_performance (EmployeeID, EmployeeName, Region, SalesTarget, ActualSales, BonusEligibility) VALUES ( 203, 'Michael Tan', 'East', 1800, 1900, 'Yes');
INSERT into employees_performance (EmployeeID, EmployeeName, Region, SalesTarget, ActualSales, BonusEligibility) VALUES ( 204, 'Samuel Green', 'West', 2500, 2600, 'Yes');
INSERT into employees_performance (EmployeeID, EmployeeName, Region, SalesTarget, ActualSales, BonusEligibility) VALUES ( 205, 'Alice Brown', 'North', 3000, 2700, 'No');

--- Retrieving employees who exceeded their sales target by 10%
SELECT EmployeeName, Region, SalesTarget, ActualSales, (ActualSales - SalesTarget) AS Difference,
((ActualSales/SalesTarget) * 100) AS Sales_percentage
FROM  
employees_performance
WHERE 
ActualSales > (1.1 * SalesTarget);

--- Employees who are eligible for bonuses
SELECT EmployeeId, EmployeeName, Region, BonusEligibility
FROM employees_performance
WHERE BonusEligibility = 'Yes';

--- Region with the highest sales using group by and order by
SELECT Region, sum(ActualSales) AS TotalSales, sum(SalesTarget) AS TotalTarget,  
(sum(ActualSales) / sum(SalesTarget)) * 100 AS performance_percentage
FROM employees_performance
GROUP BY Region Order by performance_percentage DESC LIMIT 1;

--- Region with the highest sales using group by and order by
SELECT Region, sum(ActualSales) AS TotalSales
FROM employees_performance
GROUP BY Region
ORDER BY TotalSales DESC LIMIT 1;

