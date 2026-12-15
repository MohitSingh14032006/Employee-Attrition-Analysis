
USE employee_attrition_db;

-- 1. Total employee records
SELECT COUNT(*) AS total_employees
FROM employees_raw;

-- 2. Missing values in important columns
SELECT
    SUM(Age IS NULL) AS missing_age,
    SUM(Attrition IS NULL) AS missing_attrition,
    SUM(Department IS NULL) AS missing_department,
    SUM(MonthlyIncome IS NULL) AS missing_income,
    SUM(YearsAtCompany IS NULL) AS missing_tenure
FROM employees_raw;

-- 3. Duplicate employee IDs
SELECT EmployeeNumber, COUNT(*) AS duplicate_count
FROM employees_raw
GROUP BY EmployeeNumber
HAVING COUNT(*) > 1;

-- 4. Invalid age values
SELECT *
FROM employees_raw
WHERE Age < 18 OR Age > 65;

-- 5. Invalid attrition values
SELECT *
FROM employees_raw
WHERE Attrition NOT IN ('Yes', 'No')
   OR Attrition IS NULL;

-- 6. Invalid tenure values
SELECT *
FROM employees_raw
WHERE YearsAtCompany < 0;

-- 7. Department distribution
SELECT
    Department,
    COUNT(*) AS total_employees
FROM employees_raw
GROUP BY Department;

-- 8. Salary range
SELECT
    MIN(MonthlyIncome) AS minimum_income,
    MAX(MonthlyIncome) AS maximum_income,
    ROUND(AVG(MonthlyIncome), 2) AS average_income
FROM employees_raw;
