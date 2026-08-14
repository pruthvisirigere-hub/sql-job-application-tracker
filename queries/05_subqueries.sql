-- 1. Jobs with minimum salary above average
SELECT
    job_id,
    job_title,
    location,
    salary_min
FROM jobs
WHERE salary_min > (
    SELECT AVG(salary_min)
    FROM jobs
);


-- 2. Applications for jobs located in New York
SELECT *
FROM applications
WHERE job_id IN (
    SELECT job_id
    FROM jobs
    WHERE location = 'New York, NY'
);


-- 3. Companies that have jobs
SELECT *
FROM companies
WHERE company_id IN (
    SELECT company_id
    FROM jobs
);