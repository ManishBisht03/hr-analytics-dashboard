CREATE DATABASE hr_analytics;

USE hr_analytics;

DESCRIBE employee_attrition_cleaned;

SELECT COUNT(*) AS Total_Employees
FROM employee_attrition_cleaned;

SELECT COUNT(*) AS Attrition_Count
FROM employee_attrition_cleaned
WHERE Attrition='Yes';

SELECT ROUND(SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),2) AS Attrition_Rate_Percent
FROM employee_attrition_cleaned;

SELECT
ROUND(AVG(MonthlyIncome),2) AS Avg_Salary
FROM employee_attrition_cleaned;

SELECT ROUND(AVG(`ï»¿Age`),2) AS Avg_Age
FROM employee_attrition_cleaned;

ALTER TABLE employee_attrition_cleaned
CHANGE COLUMN `ï»¿Age` Age INT;

DESCRIBE employee_attrition_cleaned;

SELECT ROUND(AVG(Age),2) AS Avg_Age
FROM employee_attrition_cleaned;

SELECT ROUND(AVG(MonthlyIncome),2) AS Avg_Salary
FROM employee_attrition_cleaned;

SELECT
ROUND(AVG(YearsAtCompany),2) AS Avg_Years
FROM employee_attrition_cleaned;

SELECT
Department,
COUNT(*) AS Employees,
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS Attrition_Count
FROM employee_attrition_cleaned
GROUP BY Department
ORDER BY Attrition_Count DESC;

SELECT
JobRole,
COUNT(*) AS Employees,
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS Attrition_Count
FROM employee_attrition_cleaned
GROUP BY JobRole
ORDER BY Attrition_Count DESC;

SELECT
Gender,
COUNT(*) AS Employees,
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS Attrition_Count
FROM employee_attrition_cleaned
GROUP BY Gender;

SELECT
OverTime,
COUNT(*) AS Employees,
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS Attrition_Count
FROM employee_attrition_cleaned
GROUP BY OverTime;

SELECT
Education,
COUNT(*) AS Employees,
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS Attrition_Count
FROM employee_attrition_cleaned
GROUP BY Education;

SELECT
EmployeeNumber,
MonthlyIncome,
JobRole
FROM employee_attrition_cleaned
ORDER BY MonthlyIncome DESC
LIMIT 10;
