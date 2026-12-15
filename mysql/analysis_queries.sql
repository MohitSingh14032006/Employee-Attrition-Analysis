
USE employee_attrition_db;

-- 1. Overall Attrition Rate
SELECT
    COUNT(*) AS total_employees,
    SUM(Attrition = 'Yes') AS employees_left,
    ROUND(
        SUM(Attrition = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM employees_raw;


-- 2. Attrition by Department
SELECT
    Department,
    COUNT(*) AS total_employees,
    SUM(Attrition = 'Yes') AS employees_left,
    ROUND(
        SUM(Attrition = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM employees_raw
GROUP BY Department
ORDER BY attrition_rate DESC;


-- 3. Attrition by Tenure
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
GROUP BY tenure_group
ORDER BY MIN(YearsAtCompany);


-- 4. Attrition by Salary Band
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
GROUP BY salary_band
ORDER BY
    CASE salary_band
        WHEN 'Low' THEN 1
        WHEN 'Medium' THEN 2
        WHEN 'High' THEN 3
        ELSE 4
    END;
