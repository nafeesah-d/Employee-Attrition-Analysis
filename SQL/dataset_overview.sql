SELECT *
FROM EmployeeAttrition

--no of employees in the dataset
SELECT COUNT(*) as no_of_employees
FROM EmployeeAttrition

--how many columns the table has
SELECT COUNT(*) as no_of_columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'EmployeeAttrition'

--are there duplicate employee records
SELECT EmployeeNumber, COUNT(*) as record_count
FROM EmployeeAttrition
GROUP BY EmployeeNumber
HAVING COUNT(*) > 1

--min and max age of employees
SELECT MIN(Age) as min_age, MAX(Age) as max_age
FROM EmployeeAttrition

--departments represented in the company
SELECT DISTINCT Department
FROM EmployeeAttrition

--different job roles available
SELECT DISTINCT JobRole
FROM EmployeeAttrition