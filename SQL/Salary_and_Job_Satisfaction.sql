SELECT *
FROM EmployeeAttrition

--average monthly salary across the company
SELECT
    AVG(CAST(MonthlyIncome AS DECIMAL(10,2))) AS Average_Salary
FROM EmployeeAttrition

--Which department has the highest average salary?
SELECT Department, AVG(MonthlyIncome) as avg_monthly_salary
FROM EmployeeAttrition
GROUP BY Department
ORDER BY AVG(MonthlyIncome) DESC

--Which job role has the highest average salary?
SELECT JobRole, AVG(MonthlyIncome) as avg_monthly_salary
FROM EmployeeAttrition
GROUP BY JobRole
ORDER BY AVG(MonthlyIncome) DESC

--Do employees who leave earn more or less than employees who stay?
SELECT Attrition, AVG(MonthlyIncome) as avg_monthly_salary
FROM EmployeeAttrition
GROUP BY Attrition
ORDER BY AVG(MonthlyIncome) DESC

--What is the average job satisfaction rating?
SELECT AVG(CAST(JobSatisfaction AS DECIMAL(10,2))) as avg_job_satisfaction
FROM EmployeeAttrition

--Do employees with lower job satisfaction have higher attrition?
SELECT
    JobSatisfaction,
    COUNT(*) as employee_count,
    COUNT( CASE WHEN Attrition = 'Yes' THEN 1 END) as Employees_left,
    CAST(
        COUNT( 
            CASE WHEN Attrition = 'Yes' THEN 1 END) * 100.0 / COUNT(*) AS DECIMAL(10,2)
            ) AS Attrition_rate
FROM EmployeeAttrition
GROUP BY JobSatisfaction
ORDER BY Attrition_rate DESC

--Does salary level appear to be associated with attrition?
SELECT 
    CASE 
        WHEN MonthlyIncome < 3000 THEN 'Below 3000'
        WHEN MonthlyIncome BETWEEN 3000 AND 5999 THEN '3000-5999'
        WHEN MonthlyIncome BETWEEN 6000 AND 8999 THEN '6000-8999'
        ELSE '9000 and above'
    END AS Salary_level,
    COUNT(*) AS Employee_count,
    COUNT( CASE WHEN Attrition = 'Yes' THEN 1 END) AS employees_left,
    CAST(
        COUNT(
            CASE WHEN Attrition = 'Yes' THEN 1 END) * 100.0 / COUNT(*) AS DECIMAL(10,2)
        ) AS Attrition_rate
FROM EmployeeAttrition
GROUP BY 
    CASE 
        WHEN MonthlyIncome < 3000 THEN 'Below 3000'
        WHEN MonthlyIncome BETWEEN 3000 AND 5999 THEN '3000-5999'
        WHEN MonthlyIncome BETWEEN 6000 AND 8999 THEN '6000-8999'
        ELSE '9000 and above'
    END
ORDER BY Attrition_rate DESC
