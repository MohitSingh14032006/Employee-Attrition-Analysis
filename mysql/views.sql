
USE employee_attrition_db;

-- 1. Overall Attrition KPI
CREATE OR REPLACE VIEW vw_overall_attrition AS
SELECT
    COUNT(*) AS total_employees,
    SUM(Attrition = 'Yes') AS employees_left,
    SUM(Attrition = 'No') AS employees_stayed,
    ROUND(
        SUM(Attrition = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM employees_raw;


-- 2. Department Attrition
CREATE OR REPLACE VIEW vw_department_attrition AS
SELECT
    Department,
    COUNT(*) AS total_employees,
    SUM(Attrition = 'Yes') AS employees_left,
    ROUND(
        SUM(Attrition = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM employees_raw
GROUP BY Department;


-- 3. Tenure Attrition
CREATE OR REPLACE VIEW vw_tenure_attrition AS
SELECT
    CASE
        WHEN YearsAtCompany <= 1 THEN '0-1 Years'
        WHEN YearsAtCompany BETWEEN 2 AND 5 THEN '2-5 Years'
        WHEN YearsAtCompany BETWEEN 6 AND 10 THEN '6-10 Years'
        ELSE '11+ Years'
    END AS tenure_group,
    COUNT(*) AS total_employees,
    SUM(Attrition = 'Yes') AS employees_left,
    ROUND(
        SUM(Attrition = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM employees_raw
GROUP BY tenure_group;


-- 4. Salary Attrition
CREATE OR REPLACE VIEW vw_salary_attrition AS
SELECT
    CASE
        WHEN MonthlyIncome < 2000 THEN 'Low'
        WHEN MonthlyIncome BETWEEN 2000 AND 4999 THEN 'Medium'
        WHEN MonthlyIncome BETWEEN 5000 AND 9999 THEN 'High'
        ELSE 'Very High'
    END AS salary_band,
    COUNT(*) AS total_employees,
    SUM(Attrition = 'Yes') AS employees_left,
    ROUND(
        SUM(Attrition = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM employees_raw
GROUP BY salary_band;
