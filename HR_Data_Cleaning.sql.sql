-- data cleaning 

select *
from hr_employee_attrition; 


-- . Remove Duplicates
-- 2. Standardize the data   
-- 3. Null values or blank values  
-- 4. Remove any columns 

CREATE TABLE employee_staging
LIKE employee_attrition;
 --  not work in raw data-- 

INSERT INTO employee_staging
SELECT *
FROM employee_attrition;

select *
from employee_staging; 
SELECT COUNT(*)
FROM employee_staging;

-- Duplicates 
SELECT *,
ROW_NUMBER() OVER(
PARTITION BY EmployeeNumber
) AS row_num
FROM employee_staging;

DELETE
FROM employee_staging
WHERE row_num > 1;
  -- Missing Values
  
SELECT *
FROM employee_staging
WHERE MonthlyIncome IS NULL;

SELECT DISTINCT Gender
FROM employee_staging;

SELECT DISTINCT Department
FROM employee_staging;

SELECT DISTINCT JobRole
FROM employee_staging;

SELECT DISTINCT MaritalStatus
FROM employee_staging;

SELECT DISTINCT BusinessTravel
FROM employee_staging;


ALTER TABLE employee_staging
RENAME COLUMN `ï»¿Age` TO Age;
-- Data Types
DESC employee_staging;

SELECT COUNT(*) AS total_rows,
COUNT(DISTINCT EmployeeNumber) AS unique_employees
FROM employee_staging;

-- "Performed duplicate checks using EmployeeNumber and confirmed no duplicate records were present."

-- Unnecessary Columns
 SELECT DISTINCT Over18
FROM employee_staging;

SELECT Over18, COUNT(*)
FROM employee_staging
GROUP BY Over18;

ALTER TABLE employee_staging
DROP COLUMN Over18;




SELECT DISTINCT EmployeeCount
FROM employee_staging;
SELECT DISTINCT StandardHours
FROM employee_staging;

ALTER TABLE employee_staging
DROP COLUMN Over18,
DROP COLUMN EmployeeCount,
DROP COLUMN StandardHours;

-- removed redundant columns containing constant values (Over18, EmployeeCount, StandardHours) to improve dataset usability.


-- EDA  
-- Attrition Count 
SELECT Attrition,
COUNT(*)
FROM employee_staging
GROUP BY Attrition;

 --  Attrition by Department
 SELECT Department,
COUNT(*) AS Employees
FROM employee_staging
WHERE Attrition='Yes'
GROUP BY Department
ORDER BY Employees DESC;

--  Average Salary by Job Role
SELECT JobRole,
ROUND(AVG(MonthlyIncome),2)
FROM employee_staging
GROUP BY JobRole
ORDER BY AVG(MonthlyIncome) DESC;

-- Average Age by Attrition
SELECT Attrition,
ROUND(AVG(Age),2)
FROM employee_staging
GROUP BY Attrition;
