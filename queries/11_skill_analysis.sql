-- Count how often each skill appears across jobs
SELECT
    skills.skill_name,
    COUNT(*) AS job_count
FROM job_skills
JOIN skills
    ON job_skills.skill_id = skills.skill_id
GROUP BY skills.skill_name
ORDER BY job_count DESC;