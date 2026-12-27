-- What is the total number of employees, how many left (Attrition = 'Yes'), and what is the attrition rate in %?
SELECT 
    COUNT(*),
    SUM(CASE
        WHEN Attrition = 'Yes' THEN 1
        ELSE 0
    END) AS employee_left,
    ROUND(SUM(CASE
                WHEN Attrition = 'Yes' THEN 1
                ELSE 0
            END) / COUNT(*) * 100,
            2) AS attrition_rate
FROM
    hr_attrition;
-- What is the attrition rate for each Department?
SELECT 
    Department,
    ROUND(SUM(CASE
                WHEN Attrition = 'Yes' THEN 1
                ELSE 0
            END) / COUNT(*) * 100,
            2) AS Attrition_rate
FROM
    hr_attrition
GROUP BY Department
ORDER BY Attrition_rate DESC;
-- Which JobRole has the highest attrition rate? Show them from highest to lowest.
SELECT 
    JobRole,
    ROUND(SUM(CASE
                WHEN Attrition = 'Yes' THEN 1
                ELSE 0
            END) / COUNT(*) * 100,
            2) AS Attrition_rate
FROM
    hr_attrition
GROUP BY JobRole
ORDER BY Attrition_rate DESC;
-- Do employees who work OverTime leave more than those who don't?
SELECT 
    OverTime,
    ROUND(SUM(CASE
                WHEN Attrition = 'Yes' THEN 1
                ELSE 0
            END) / COUNT(*) * 100,
            2) AS Attrition_rate
FROM
    hr_attrition
GROUP BY OverTime
ORDER BY Attrition_rate DESC;
-- Is the average MonthlyIncome lower for people who left than for people who stayed?
SELECT 
    Attrition, ROUND(AVG(MonthlyIncome), 2) AS avg_income
FROM
    hr_attrition
GROUP BY Attrition
ORDER BY avg_income DESC;
-- Does attrition change by age? Group Age into under 25, 25-34, 35-44 and 45+.
SELECT 
    CASE
        WHEN Age < 25 THEN 'Under 25'
        WHEN Age BETWEEN 25 AND 34 THEN '25-34'
        WHEN Age BETWEEN 35 AND 44 THEN '35-44'
        ELSE '45+'
    END AS age_group,
    ROUND(SUM(CASE
                WHEN Attrition = 'Yes' THEN 1
                ELSE 0
            END) / COUNT(*) * 100,
            2) AS Attrition_rate
FROM
    hr_attrition
GROUP BY age_group
ORDER BY Attrition_rate DESC;
-- Which JobRole and Department combinations have the highest attrition, but only those with at least 20 employees?
SELECT 
    COUNT(*),
    JobRole,
    Department,
    ROUND(SUM(CASE
                WHEN Attrition = 'Yes' THEN 1
                ELSE 0
            END) / COUNT(*) * 100,
            2) AS Attrition_rate
FROM
    hr_attrition
GROUP BY JobRole , Department
HAVING COUNT(*) >= 20
ORDER BY Attrition_rate DESC;

