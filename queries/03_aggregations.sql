-- 1. Count total applications
SELECT COUNT(*) AS total_applications
FROM applications;

-- 2. Count applications by status
SELECT
    status,
    COUNT(*) AS total
FROM applications
GROUP BY status;

-- 3. Count applications by source
SELECT
    source,
    COUNT(*) AS total
FROM applications
GROUP BY source;

-- 4. Count jobs by location
SELECT
    location,
    COUNT(*) AS total_jobs
FROM jobs
GROUP BY location;

-- 5. Show highest minimum salary
SELECT MAX(salary_min) AS highest_min_salary
FROM jobs;