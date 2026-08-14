SELECT
    jobs.job_title,
    skills.skill_name
FROM job_skills
JOIN jobs
    ON job_skills.job_id = jobs.job_id
JOIN skills
    ON job_skills.skill_id = skills.skill_id
ORDER BY jobs.job_title, skills.skill_name;