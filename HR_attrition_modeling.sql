/*
===========================================
IBM HR ATTRITION ANALYSIS
Author : Supriya Dixit
Tools : SQL Server
Dataset : IBM HR Attrition Dataset

Skills Used:
- GROUP BY
- Aggregate Functions
- CASE WHEN
- CTE
- Window Functions
- Correlated Subqueries
===========================================
*/



CREATE DATABASE hr_attrition;
USE hr_attrition;
SELECT * FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]
SELECT COUNT(*) AS Total_Employees
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]


-------------------------------------------
SELECT COUNT(*) AS Employees_Left
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]
WHERE attrition = 1;

--------------------------------------------OVERALL ATTRITION RATE
SELECT
ROUND(
(COUNT(CASE WHEN attrition = 1 THEN 1 END) * 100.0) / COUNT(*),2
) AS Attrition_Rate
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]


------------------------------------------AVERAGE EMPLOYEE AGE
SELECT ROUND(AVG(age),2) AS Average_Age
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition];

------------------------------------------AVERAGE MONTHLY INCOME

SELECT ROUND(AVG(monthlyincome),2) AS Average_Monthly_Income
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]


------------------------------------------Attrition by job role

SELECT
    jobrole,
    COUNT(*) AS total_employees,
    COUNT(CASE WHEN attrition = 1 THEN 1 END) AS employees_left,
    ROUND(
        COUNT(CASE WHEN attrition = 1 THEN 1 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]
GROUP BY jobrole
ORDER BY attrition_rate DESC;

------------------------------------------ATTRITION BY DEPARTMENT
SELECT
    department,
    COUNT(*) AS total_employees,
    COUNT(CASE WHEN attrition = 1 THEN 1 END) AS employees_left,
    ROUND(
        COUNT(CASE WHEN attrition = 1 THEN 1 END) * 100.0 / COUNT(*),2
    ) AS attrition_rate
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]
GROUP BY department
ORDER BY attrition_rate DESC;

--------------------------------------------Attrition by Gender

SELECT
    gender,
    COUNT(*) AS total_employees,
    COUNT(CASE WHEN attrition = 1 THEN 1 END) AS employees_left,
    ROUND(
        COUNT(CASE WHEN attrition = 1 THEN 1 END) * 100.0 / COUNT(*),2
    ) AS attrition_rate
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]
GROUP BY gender
ORDER BY attrition_rate DESC;


-------------------------------------------Attrition by Marital Status

SELECT
    maritalstatus,
    COUNT(*) AS total_employees,
    COUNT(CASE WHEN attrition = 1 THEN 1 END) AS employees_left,
    ROUND(
        COUNT(CASE WHEN attrition = 1 THEN 1 END) * 100.0 / COUNT(*),2
    ) AS attrition_rate
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]
GROUP BY maritalstatus
ORDER BY attrition_rate DESC;

--------------------------------------------Attrition by Business Travel

SELECT
    businesstravel,
    COUNT(*) AS total_employees,
    COUNT(CASE WHEN attrition = 1 THEN 1 END) AS employees_left,
    ROUND(
        COUNT(CASE WHEN attrition = 1 THEN 1 END) * 100.0 / COUNT(*),2
    ) AS attrition_rate
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]
GROUP BY businesstravel
ORDER BY attrition_rate DESC;

---------------------------------------------Attrition by Overtime

SELECT
    overtime,
    COUNT(*) AS total_employees,
    COUNT(CASE WHEN attrition = 1 THEN 1 END) AS employees_left,
    ROUND(
        COUNT(CASE WHEN attrition = 1 THEN 1 END) * 100.0 / COUNT(*),2
    ) AS attrition_rate
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]
GROUP BY overtime
ORDER BY attrition_rate DESC;

---------------------------------------------Average Monthly Income by Department

SELECT
    department,
    ROUND(AVG(monthlyincome),2) AS avg_monthly_income
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]
GROUP BY department
ORDER BY avg_monthly_income DESC;

---------------------------------------------Average Job Satisfaction by Department
SELECT
    department,
    ROUND(AVG(CAST(jobsatisfaction AS FLOAT)),2) AS avg_job_satisfaction
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]
GROUP BY department
ORDER BY avg_job_satisfaction DESC;


--------------------------------------------Average Years at Company by Department

SELECT
    department,
    ROUND(AVG(CAST(yearsatcompany AS FLOAT)),2) AS avg_years_at_company
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]
GROUP BY department
ORDER BY avg_years_at_company DESC;


---------------------------------------------Top 5 Highest Paid Employees

SELECT TOP 5
    employeenumber,
    jobrole,
    department,
    monthlyincome
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]
ORDER BY monthlyincome DESC;

----------------------------------------------Top 5 Highest Paid Employees in Each Department (DENSE_RANKQuery 16: Top 5 Highest Paid Employees in Each Department (DENSE_RANK)

WITH SalaryRank AS (
    SELECT
        department,
        employeenumber,
        jobrole,
        monthlyincome,
        DENSE_RANK() OVER(
            PARTITION BY department
            ORDER BY monthlyincome DESC
        ) AS salary_rank
    FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]
)

SELECT *
FROM SalaryRank
WHERE salary_rank <= 5;

[dbo].[WA_Fn-UseC_-HR-Employee-Attrition]



-----------------------------------------------Rank Employees by Monthly Income


SELECT
    employeenumber,
    department,
    jobrole,
    monthlyincome,
    RANK() OVER(
        ORDER BY monthlyincome DESC
    ) AS salary_rank
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]

-----------------------------------------------Row Number by Department

SELECT
    department,
    employeenumber,
    jobrole,
    ROW_NUMBER() OVER(
        PARTITION BY department
        ORDER BY monthlyincome DESC
    ) AS row_num
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]

-----------------------------------------------Salary Category (CASE WHEN)
SELECT
    employeenumber,
    monthlyincome,

    CASE
        WHEN monthlyincome < 5000 THEN 'Low Salary'
        WHEN monthlyincome BETWEEN 5000 AND 10000 THEN 'Medium Salary'
        ELSE 'High Salary'
    END AS salary_category

FROM  [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]

-----------------------------------------------Experience Category

SELECT
    employeenumber,
    totalworkingyears,

    CASE
        WHEN totalworkingyears < 5 THEN 'Junior'
        WHEN totalworkingyears BETWEEN 5 AND 10 THEN 'Mid-Level'
        ELSE 'Senior'
    END AS experience_level

FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]

------------------------------------------------Employees Earning More Than Department Average (Subquery)
SELECT
    employeenumber,
    department,
    monthlyincome
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]h1
WHERE monthlyincome >
(
    SELECT AVG(monthlyincome)
    FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition] h2
    WHERE h1.department = h2.department
);

-------------------------------------------------Department with Highest Average Salary

SELECT TOP 1
    department,
    ROUND(AVG(monthlyincome),2) AS avg_salary
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition] 
GROUP BY department
ORDER BY avg_salary DESC;


------------------------------------------------Attrition Risk Category
SELECT
    employeenumber,
    overtime,
    jobsatisfaction,

    CASE
        WHEN overtime = 1 AND jobsatisfaction <= 2
            THEN 'High Risk'

        WHEN overtime = 1
            THEN 'Medium Risk'

        ELSE 'Low Risk'

    END AS attrition_risk

FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition] 

-----------------------------------------------Employees with Above Average Experience
SELECT
    employeenumber,
    totalworkingyears
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition] 
WHERE totalworkingyears >
(
    SELECT AVG(totalworkingyears)
    FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition] 
);

-----------------------------------------------Department-wise Employee Count
SELECT
    department,
    COUNT(*) AS employee_count
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]  
GROUP BY department
ORDER BY employee_count DESC;
