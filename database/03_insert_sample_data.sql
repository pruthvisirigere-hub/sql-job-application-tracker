INSERT INTO applications (
    job_id,
    application_date,
    status,
    source,
    notes
)
VALUES
    (1, '2026-08-12', 'Applied', 'LinkedIn', 'Applied through company careers page'),
    (2, '2026-08-11', 'Interview', 'Company Website', 'Recruiter scheduled first interview'),
    (3, '2026-08-10', 'Applied', 'Indeed', 'Waiting for response'),
    (4, '2026-08-09', 'Rejected', 'LinkedIn', 'Application closed');

INSERT INTO interviews (
    application_id,
    interview_date,
    interview_type,
    interviewer_name,
    result,
    notes
)
VALUES
    (1, '2026-08-20', 'Technical', 'Hiring Manager', 'Pending', 'SQL and Python interview'),
    (2, '2026-08-18', 'Recruiter', 'Recruiter', 'Passed', 'Initial screening completed');

INSERT INTO skills (skill_name)
VALUES
    ('Python'),
    ('SQL'),
    ('Machine Learning'),
    ('Docker'),
    ('RAG');

INSERT INTO job_skills (job_id, skill_id)
VALUES
    (1, 1),
    (1, 2),
    (1, 3),

    (2, 1),
    (2, 2),
    (2, 3),
    (2, 5),

    (3, 1),
    (3, 2),
    (3, 4),

    (4, 1),
    (4, 2),
    (4, 3);