# SQL Job Application Tracker

A PostgreSQL-based relational database project designed to track job opportunities, applications, interviews, and required skills.

The project demonstrates practical SQL and relational database concepts using a real-world job-search use case.

## Project Purpose

The Job Application Tracker helps organize and analyze:

* Companies
* Job opportunities
* Job locations
* Salary ranges
* Applications
* Application statuses
* Interviews
* Job sources
* Required technical skills

The database can be used locally to track real job applications while the GitHub repository contains only sample or fictional data for demonstration purposes.

## Database Architecture

The main relationship is:

```text
Companies
    ↓
Jobs
    ↓
Applications
    ↓
Interviews
```

Job skills use a many-to-many relationship:

```text
Jobs
   ↔
Job Skills
   ↔
Skills
```

## ER Diagram

![ER Diagram](diagrams/er_diagram.png)

## Database Tables

### companies

Stores company information.

Important fields:

* `company_id`
* `company_name`
* `industry`
* `location`
* `website`

### jobs

Stores individual job opportunities.

Important fields:

* `job_id`
* `company_id`
* `job_title`
* `location`
* `employment_type`
* `work_mode`
* `salary_min`
* `salary_max`
* `job_url`
* `date_posted`

### applications

Tracks applications submitted for jobs.

Important fields:

* `application_id`
* `job_id`
* `application_date`
* `status`
* `source`
* `notes`

### interviews

Tracks interviews related to applications.

Important fields:

* `interview_id`
* `application_id`
* `interview_date`
* `interview_type`
* `interviewer_name`
* `result`
* `notes`

### skills

Stores technical skills associated with jobs.

Examples:

* Python
* SQL
* Machine Learning
* Docker
* RAG

### job_skills

Creates a many-to-many relationship between jobs and skills.

Important fields:

* `job_id`
* `skill_id`

The combination of `job_id` and `skill_id` is used as the primary key.

## SQL Concepts Demonstrated

This project demonstrates:

* Database creation
* Table creation
* Data types
* Primary keys
* Foreign keys
* Constraints
* INSERT
* SELECT
* WHERE
* ORDER BY
* GROUP BY
* HAVING
* JOIN
* LEFT JOIN
* Aggregate functions
* Subqueries
* Common Table Expressions (CTEs)
* CASE statements
* Window functions
* Views
* Indexes
* Transactions
* Many-to-many relationships

## Example Query

The following query displays the complete job application lifecycle:

```sql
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
```

## Skill Analysis

The database can analyze which technical skills appear most frequently across tracked jobs.

```sql
SELECT
    skills.skill_name,
    COUNT(*) AS job_count
FROM job_skills
JOIN skills
    ON job_skills.skill_id = skills.skill_id
GROUP BY skills.skill_name
ORDER BY job_count DESC;
```

This can help identify which technical skills appear most frequently across target roles and which skills may be worth prioritizing during job preparation.

## Project Screenshots

### Application Pipeline

![Application Pipeline](screenshots/application_pipeline.png)

### Skill Analysis

![Skill Analysis](screenshots/skill_analysis.png)

### Salary Ranking with Window Functions

![Salary Ranking](screenshots/salary_ranking.png)

## Project Structure

```text
sql-job-application-tracker/
│
├── database/
│   ├── 01_create_database.sql
│   ├── 02_create_tables.sql
│   └── 03_insert_sample_data.sql
│
├── queries/
│   ├── 01_joins.sql
│   ├── 02_filtering.sql
│   ├── 03_aggregations.sql
│   ├── 04_sorting_having.sql
│   ├── 05_subqueries.sql
│   ├── 06_ctes.sql
│   ├── 07_case.sql
│   ├── 08_window_functions.sql
│   ├── 09_full_application_pipeline.sql
│   ├── 10_job_skills.sql
│   └── 11_skill_analysis.sql
│
├── advanced/
│   ├── 01_views.sql
│   ├── 02_indexes.sql
│   └── 03_transactions.sql
│
├── diagrams/
│   ├── er_diagram.md
│   └── er_diagram.png
│
├── screenshots/
│   ├── application_pipeline.png
│   ├── skill_analysis.png
│   └── salary_ranking.png
│
└── README.md
```

## Technologies

* PostgreSQL
* SQL
* pgAdmin 4

## How to Run

1. Install PostgreSQL and pgAdmin 4.
2. Run:

```sql
CREATE DATABASE job_application_tracker;
```

3. Connect to the `job_application_tracker` database.
4. Run:

```text
database/02_create_tables.sql
```

5. Run:

```text
database/03_insert_sample_data.sql
```

6. Run the SQL examples inside the `queries/` folder.
7. Run the advanced examples inside the `advanced/` folder.

## Example Use Cases

The database can answer questions such as:

* Which jobs have I applied to?
* Which applications are still waiting for a response?
* Which applications reached the interview stage?
* Which job locations appear most frequently?
* Which job sources are used most often?
* Which technical skills appear most often across target jobs?
* Which jobs have the highest salary ranges?
* How many applications exist for each status?

## Real-World Use

The same database structure can be used locally as a personal job application tracker.

For example, real applications can be stored locally with information such as:

* Company
* Job title
* Location
* Application date
* Application status
* Job source
* Interview information
* Required skills

Real personal job-search data should remain private and should not be committed to a public GitHub repository.

The GitHub repository should contain only sample or fictional data.

## Skills Demonstrated

This project demonstrates practical experience with:

* SQL
* PostgreSQL
* Relational database design
* Data modeling
* Primary and foreign key relationships
* Many-to-many relationships
* SQL joins
* Data filtering and aggregation
* Subqueries
* CTEs
* Window functions
* Database views
* Indexing
* Transactions
* Query optimization concepts
* Analytical SQL
