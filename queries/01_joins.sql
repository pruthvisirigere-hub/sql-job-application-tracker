SELECT
    jobs.job_id,
    companies.company_name,
    jobs.job_title,
    jobs.location,
    jobs.employment_type,
    jobs.work_mode,
    jobs.salary_min,
    jobs.salary_max,
    jobs.date_posted
FROM jobs
JOIN companies
    ON jobs.company_id = companies.company_id;

SELECT
    companies.company_name,
    jobs.job_title,
    jobs.location,
    applications.application_date,
    applications.status,
    applications.source
FROM applications
JOIN jobs
    ON applications.job_id = jobs.job_id
JOIN companies
    ON jobs.company_id = companies.company_id;