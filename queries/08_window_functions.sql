-- 1. Rank jobs by minimum salary
SELECT
    job_id,
    job_title,
    location,
    salary_min,
    RANK() OVER (
        ORDER BY salary_min DESC
    ) AS salary_rank
FROM jobs;

-- 2. Show each application's status count without grouping away the rows
SELECT
    application_id,
    status,
    source,
    COUNT(*) OVER (
        PARTITION BY status
    ) AS applications_with_same_status
FROM applications;