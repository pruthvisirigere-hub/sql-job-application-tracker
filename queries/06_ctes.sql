-- 1. Show jobs with minimum salary above the average using a CTE
WITH average_salary AS (
    SELECT AVG(salary_min) AS avg_salary
    FROM jobs
)
SELECT
    job_id,
    job_title,
    location,
    salary_min
FROM jobs, average_salary
WHERE salary_min > average_salary.avg_salary;

-- 2. Count applications by status using a CTE
WITH application_counts AS (
    SELECT
        status,
        COUNT(*) AS total
    FROM applications
    GROUP BY status
)
SELECT *
FROM application_counts
ORDER BY total DESC;
