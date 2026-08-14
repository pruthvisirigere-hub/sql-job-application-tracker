-- 1. Show jobs from highest minimum salary to lowest
SELECT *
FROM jobs
ORDER BY salary_min DESC;

-- 2. Show applications from newest to oldest
SELECT *
FROM applications
ORDER BY application_date DESC;

-- 3. Show only statuses that have more than 1 application
SELECT
    status,
    COUNT(*) AS total
FROM applications
GROUP BY status
HAVING COUNT(*) > 1;