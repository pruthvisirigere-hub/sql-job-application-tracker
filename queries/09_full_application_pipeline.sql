SELECT
    companies.company_name,
    jobs.job_title,
    jobs.location,
    applications.application_date,
    applications.status,
    interviews.interview_date,
    interviews.interview_type,
    interviews.result
FROM companies
JOIN jobs
    ON companies.company_id = jobs.company_id
JOIN applications
    ON jobs.job_id = applications.job_id
LEFT JOIN interviews
    ON applications.application_id = interviews.application_id
ORDER BY applications.application_date DESC;