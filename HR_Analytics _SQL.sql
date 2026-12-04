USE project_hr_analytics;
show tables;
select*
FROM HR
LIMIT 10;
describe HR;
SELECT COUNT(*) AS Total_Employees
FROM HR;
SELECT
    location,
    COUNT(*) AS Employee_Count,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM HR),
        2
    ) AS Percentage
FROM HR
GROUP BY location;
USE project_hr_analytics;

SELECT COUNT(*) AS total_employees
FROM HR;
SELECT COUNT(*) AS total_employees
FROM HR;
SELECT department,
       COUNT(*) AS total_employees
FROM HR
GROUP BY department
ORDER BY total_employees DESC;
 SELECT
    gender,
    COUNT(*) AS total_employees
FROM HR
GROUP BY gender
ORDER BY total_employees DESC;
SELECT
    location_state,
    COUNT(*) AS total_employees
FROM HR
GROUP BY location_state
ORDER BY total_employees DESC;
SELECT
    department,
    jobtitle,
    COUNT(*) AS total_employees
FROM HR
GROUP BY department, jobtitle
ORDER BY department, total_employees DESC;
SELECT
    YEAR(hire_date) AS hire_year,
    COUNT(*) AS total_hires
FROM HR
GROUP BY YEAR(hire_date)
ORDER BY hire_year;
SELECT
    ROUND(AVG(Age), 2) AS average_employee_age
FROM HR;
SELECT
    race,
    COUNT(*) AS total_employees
FROM HR
GROUP BY race
ORDER BY total_employees DESC;
SELECT
    race,
    COUNT(*) AS total_employees
FROM HR
GROUP BY race
ORDER BY total_employees DESC;
SELECT
    location,
    COUNT(*) AS total_employees,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM HR),
        2
    ) AS percentage
FROM HR
GROUP BY location;
SELECT
    YEAR(termdate) AS termination_year,
    COUNT(*) AS total_terminations
FROM HR
WHERE termdate IS NOT NULL
GROUP BY YEAR(termdate)
ORDER BY termination_year;
SELECT
    COUNT(*) AS active_employees
FROM HR
WHERE termdate IS NULL
   OR termdate = '0000-00-00';
   SELECT
    location_city,
    COUNT(*) AS total_employees
FROM HR
GROUP BY location_city
ORDER BY total_employees DESC;
SELECT
    CASE
        WHEN Age < 25 THEN 'Under 25'
        WHEN Age BETWEEN 25 AND 34 THEN '25-34'
        WHEN Age BETWEEN 35 AND 44 THEN '35-44'
        WHEN Age BETWEEN 45 AND 54 THEN '45-54'
        ELSE '55 and Above'
    END AS age_group,
    COUNT(*) AS total_employees
FROM HR
GROUP BY age_group
ORDER BY age_group;
SELECT
    department,
    COUNT(*) AS total_hires
FROM HR
GROUP BY department
ORDER BY total_hires DESC;
SELECT
    department,
    YEAR(hire_date) AS hire_year,
    COUNT(*) AS total_hires
FROM HR
GROUP BY department, YEAR(hire_date)
ORDER BY hire_year, total_hires DESC;
SELECT
    id,
    COUNT(*) AS duplicate_count
FROM HR
GROUP BY id
HAVING COUNT(*) > 1;
SELECT
    SUM(id IS NULL) AS missing_ids,
    SUM(first_name IS NULL) AS missing_first_names,
    SUM(department IS NULL) AS missing_departments,
    SUM(hire_date IS NULL) AS missing_hire_dates
FROM HR;
SELECT *
FROM HR
WHERE Age < 18 OR Age > 100;
SELECT
    COUNT(*) AS total_employees,
    ROUND(AVG(Age), 2) AS average_age,
    SUM(gender = 'Male') AS male_employees,
    SUM(gender = 'Female') AS female_employees,
    SUM(location = 'Remote') AS remote_employees,
    SUM(location = 'HQ') AS hq_employees,
    SUM(termdate IS NULL) AS active_employees
FROM HR;
SELECT
    SUM(TRIM(first_name) = '') AS blank_first_names,
    SUM(TRIM(last_name) = '') AS blank_last_names,
    SUM(TRIM(department) = '') AS blank_departments,
    SUM(TRIM(jobtitle) = '') AS blank_job_titles,
    SUM(TRIM(location) = '') AS blank_locations
FROM HR;
SELECT
    hire_date,
    LENGTH(hire_date) AS date_length,
    STR_TO_DATE(hire_date, '%d-%m-%Y') AS converted_date
FROM HR
LIMIT 10;
SELECT
    YEAR(STR_TO_DATE(hire_date, '%d-%m-%Y')) AS hire_year,
    COUNT(*) AS total_hires
FROM HR
WHERE STR_TO_DATE(hire_date, '%d-%m-%Y') IS NOT NULL
GROUP BY YEAR(STR_TO_DATE(hire_date, '%d-%m-%Y'))
ORDER BY hire_year;
show databases;
use project_hr_analytics;
show tables;