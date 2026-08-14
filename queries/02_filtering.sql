-- 1. Show all applications that are still in Applied status
SELECT *
FROM applications
WHERE status = 'Applied';

-- 2. Show jobs located in New York
SELECT *
FROM jobs
WHERE location = 'New York, NY';

-- 3. Show hybrid jobs
SELECT *
FROM jobs
WHERE work_mode = 'Hybrid';

-- 4. Show jobs with salary at least $120,000
SELECT *
FROM jobs
WHERE salary_min >= 120000;

-- 5. Show applications from LinkedIn
SELECT *
FROM applications
WHERE source = 'LinkedIn';