CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    industry VARCHAR(100),
    location VARCHAR(100),
    website VARCHAR(255)
);

CREATE TABLE jobs (
    job_id SERIAL PRIMARY KEY,
    company_id INTEGER NOT NULL,
    job_title VARCHAR(150) NOT NULL,
    location VARCHAR(100),
    employment_type VARCHAR(50),
    work_mode VARCHAR(50),
    salary_min INTEGER,
    salary_max INTEGER,
    job_url VARCHAR(500),
    date_posted DATE,
    FOREIGN KEY (company_id) REFERENCES companies(company_id)
);

CREATE TABLE applications (
    application_id SERIAL PRIMARY KEY,
    job_id INTEGER NOT NULL,
    application_date DATE NOT NULL,
    status VARCHAR(50) NOT NULL,
    source VARCHAR(100),
    notes TEXT,
    FOREIGN KEY (job_id) REFERENCES jobs(job_id)
);

CREATE TABLE interviews (
    interview_id SERIAL PRIMARY KEY,
    application_id INTEGER NOT NULL,
    interview_date DATE NOT NULL,
    interview_type VARCHAR(50),
    interviewer_name VARCHAR(100),
    result VARCHAR(50),
    notes TEXT,
    FOREIGN KEY (application_id)
        REFERENCES applications(application_id)
);

CREATE TABLE skills (
    skill_id SERIAL PRIMARY KEY,
    skill_name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE job_skills (
    job_id INTEGER NOT NULL,
    skill_id INTEGER NOT NULL,

    PRIMARY KEY (job_id, skill_id),

    FOREIGN KEY (job_id)
        REFERENCES jobs(job_id),

    FOREIGN KEY (skill_id)
        REFERENCES skills(skill_id)
);