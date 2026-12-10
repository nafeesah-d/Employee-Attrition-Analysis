SELECT *
FROM EmployeeAttrition

--how many male and female employees
SELECT Gender, COUNT(*) as employee_count
FROM EmployeeAttrition
GROUP BY Gender

-- average age of employees
SELECT AVG(Age) as average_emp_age
FROM EmployeeAttrition

--how many employees are single,married or divorced
SELECT MaritalStatus, COUNT(*) as MS_count
FROM EmployeeAttrition
GROUP BY MaritalStatus

--Education field with highest number of employees
SELECT TOP 1 EducationField, SUM(EmployeeCount)
FROM EmployeeAttrition
GROUP BY EducationField
ORDER BY SUM(EmployeeCount) DESC

--Average distance employees travel to work
SELECT AVG(DistanceFromHome) as avg_dist
FROM EmployeeAttrition

--age group with highest number of employees
SELECT
	CASE
		WHEN Age BETWEEN 18 AND 25 THEN '18-25'
		WHEN Age BETWEEN 26 AND 35 THEN '26-35'
		WHEN Age BETWEEN 36 AND 45 THEN '36-45'
		WHEN Age BETWEEN 46 AND 55 THEN '46-55'
		ELSE '56+'
	END AS Age_Group,
	COUNT(*) AS Employee_Count
FROM EmployeeAttrition
GROUP BY
	CASE 
		WHEN Age BETWEEN 18 AND 25 THEN '18-25'
		WHEN Age BETWEEN 26 AND 35 THEN '26-35'
		WHEN Age BETWEEN 36 AND 45 THEN '36-45'
		WHEN Age BETWEEN 46 AND 55 THEN '46-55'
		ELSE '56+'
	END
ORDER BY Employee_Count DESC
		