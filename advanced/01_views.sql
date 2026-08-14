CREATE VIEW application_overview AS
SELECT
    applications.application_id,
    companies.company_name,
    jobs.job_title,
    jobs.location,
    jobs.work_mode,
    applications.application_date,
    applications.status,
    applications.source
FROM applications
JOIN jobs
    ON applications.job_id = jobs.job_id
JOIN companies
    ON jobs.company_id = companies.company_id;