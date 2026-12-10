SELECT *
FROM EmployeeAttrition

--average number of years employees have worked at the company
SELECT
    AVG(CAST(YearsAtCompany AS DECIMAL(10,2))) AS Avg_years_at_company
FROM EmployeeAttrition

--department with longest average employee tenure
SELECT Department, AVG(YearsAtCompany) AS Avg_years_at_company
FROM EmployeeAttrition
GROUP BY Department 
ORDER BY AVG(YearsAtCompany) DESC

--Do employees with fewer years at the company leave more frequently?
SELECT
    YearsAtCompany,
    COUNT(*) AS employee_count,
    COUNT( CASE WHEN Attrition = 'Yes' THEN 1 END) as employees_left,
    CAST(
        COUNT( CASE WHEN Attrition = 'Yes' THEN 1 END ) * 100.0 / COUNT(*) AS DECIMAL(10,2)
        ) AS Attrition_rate
FROM EmployeeAttrition
GROUP BY YearsAtCompany
ORDER BY Attrition_rate DESC

--Does the number of companies an employee previously worked for relate to attrition?
SELECT
    NumCompaniesWorked,
    COUNT(*) AS employee_count,
    COUNT( CASE WHEN Attrition = 'Yes' THEN 1 END) as employees_left,
    CAST(
        COUNT( CASE WHEN Attrition = 'Yes' THEN 1 END ) * 100.0 / COUNT(*) AS DECIMAL(10,2)
        ) AS Attrition_rate
FROM EmployeeAttrition
GROUP BY NumCompaniesWorked
ORDER BY Attrition_rate DESC

--How does the number of years since an employee's last promotion relate to attrition?
SELECT
    YearsSinceLastPromotion,
    COUNT(*) AS employee_count,
    COUNT( CASE WHEN Attrition = 'Yes' THEN 1 END) as employees_left,
    CAST(
        COUNT( CASE WHEN Attrition = 'Yes' THEN 1 END ) * 100.0 / COUNT(*) AS DECIMAL(10,2)
        ) AS Attrition_rate
FROM EmployeeAttrition
GROUP BY YearsSinceLastPromotion
ORDER BY Attrition_rate DESC

--Which job roles have the highest average years of experience?
SELECT JobRole, AVG(TotalWorkingYears) AS avg_years_of_exp
FROM EmployeeAttrition
GROUP BY JobRole
ORDER BY AVG(TotalWorkingYears) DESC