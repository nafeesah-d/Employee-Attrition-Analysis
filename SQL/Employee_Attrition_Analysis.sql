SELECT *
FROM EmployeeAttrition

--how many employees have left the company
SELECT COUNT(*) AS attrition_count
FROM EmployeeAttrition
WHERE Attrition = 'Yes'

--overall employee attrition rate
SELECT
	COUNT(CASE 
		WHEN Attrition = 'Yes' THEN 1
	END) AS Employees_Left,
	COUNT(*) AS Total_Employees,

	CAST(
		COUNT(CASE
			WHEN Attrition = 'Yes' THEN 1
		END) * 100.0 / COUNT(*)
		AS DECIMAL(10,2)
	) AS Attrition_Rate
FROM EmployeeAttrition

--department with highest attrition rate
SELECT
	Department,
	COUNT(CASE WHEN Attrition = 'Yes' THEN 1 END) AS Employees_Left, 
	COUNT(*) AS Total_Employees,
	CAST(
		COUNT(CASE WHEN Attrition = 'Yes' THEN 1 END) * 100.0 / COUNT(*) AS DECIMAL(10,2)
	) AS Attrition_rate
FROM EmployeeAttrition
GROUP BY Department
ORDER BY Attrition_rate DESC

--job role with highest number of employee exits
SELECT TOP 1 JobRole, COUNT(*) as Employees_left
FROM EmployeeAttrition
WHERE Attrition = 'Yes'
GROUP BY JobRole
ORDER BY Employees_left DESC

--does gender have an association with attrition
SELECT
    Gender,
    COUNT(*) AS emp_count,

    COUNT(CASE
        WHEN Attrition = 'Yes' THEN 1
    END) AS Employees_Left,

    CAST(
        COUNT(CASE
            WHEN Attrition = 'Yes' THEN 1
        END) * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS Attrition_Rate

FROM EmployeeAttrition
GROUP BY Gender;

--does marital status appear to influence attrition
SELECT 
	MaritalStatus,
	COUNT(*) as employee_count,
	COUNT(
		CASE WHEN Attrition = 'Yes' THEN 1
	END) AS employees_left,
	CAST(
		COUNT(
			CASE WHEN Attrition = 'Yes' THEN 1
		END) * 100.0 / COUNT(*) AS DECIMAL(10,2)
		)AS Attrition_rate

FROM EmployeeAttrition
GROUP BY MaritalStatus

--Are employees who work overtime more likely to leave?
SELECT
	OverTime,
	COUNT(*) AS Employee_count,
	COUNT(
		CASE WHEN Attrition = 'Yes' THEN 1
	END) as employees_left,
	CAST(
		COUNT(
			CASE WHEN Attrition = 'Yes' THEN 1
		END) * 100.0 / COUNT(*) AS DECIMAL(10,2)
		) AS Attrition_rate
FROM EmployeeAttrition
GROUP BY OverTime
ORDER BY Attrition_rate DESC

--age group with highest attrition rate
SELECT
	CASE
		WHEN Age BETWEEN 18 AND 25 THEN '18-25'
		WHEN Age BETWEEN 26 AND 35 THEN '26-35'
		WHEN Age BETWEEN 36 AND 45 THEN '36-45'
		WHEN Age BETWEEN 46 AND 55 THEN '46-55'
		ELSE '56+'
	END AS Age_group, COUNT(*) AS Employee_count,
	COUNT(CASE WHEN Attrition = 'Yes' THEN 1 END) AS Employees_Left,
	CAST(
		COUNT(CASE WHEN Attrition = 'Yes' THEN 1 END) * 100.0 / COUNT(*) AS DECIMAL(10,2)
		) AS Attrition_rate

FROM EmployeeAttrition
GROUP BY 
	CASE
		WHEN Age BETWEEN 18 AND 25 THEN '18-25'
		WHEN Age BETWEEN 26 AND 35 THEN '26-35'
		WHEN Age BETWEEN 36 AND 45 THEN '36-45'
		WHEN Age BETWEEN 46 AND 55 THEN '46-55'
		ELSE '56+'
	END
ORDER BY Attrition_rate DESC

--Does distance from home appear to be associated with employee attrition?
SELECT
	DistanceFromHome,
	COUNT(*) AS Employee_count,
	COUNT( CASE WHEN Attrition = 'Yes' THEN 1 END) AS Employee_left,
	CAST(
		COUNT(
			CASE WHEN Attrition = 'Yes' THEN 1 END) * 100.0 / COUNT(*) AS DECIMAL(10,2)
		) AS Attrition_rate
FROM EmployeeAttrition
GROUP BY DistanceFromHome
ORDER BY Attrition_rate DESC

