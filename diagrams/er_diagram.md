companies
---------
company_id PK
company_name
industry
location
website

    1
    |
    | has many
    |
    ∞

jobs
---------
job_id PK
company_id FK
job_title
location
employment_type
work_mode
salary_min
salary_max
job_url
date_posted

    1
    |
    | has many
    |
    ∞

applications
---------
application_id PK
job_id FK
application_date
status
source
notes

    1
    |
    | has many
    |
    ∞

interviews
---------
interview_id PK
application_id FK
interview_date
interview_type
interviewer_name
result
notes


jobs
  ∞
  |
  | many-to-many
  |
  ∞
skills

through:

job_skills
---------
job_id FK
skill_id FK
PRIMARY KEY (job_id, skill_id)