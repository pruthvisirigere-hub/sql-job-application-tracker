-- 1. Categorize jobs by salary
SELECT
    job_title,
    location,
    salary_min,
    CASE
        WHEN salary_min >= 120000 THEN 'High Salary'
        WHEN salary_min >= 110000 THEN 'Medium Salary'
        ELSE 'Lower Salary'
    END AS salary_category
FROM jobs;

-- 2. Categorize application status
SELECT
    application_id,
    status,
    CASE
        WHEN status = 'Interview' THEN 'Active Opportunity'
        WHEN status = 'Applied' THEN 'Waiting'
        WHEN status = 'Rejected' THEN 'Closed'
        ELSE 'Other'
    END AS application_category
FROM applications;
