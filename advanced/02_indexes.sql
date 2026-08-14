-- Index for frequently filtering applications by status
CREATE INDEX idx_applications_status
ON applications(status);

-- Index for frequently filtering jobs by location
CREATE INDEX idx_jobs_location
ON jobs(location);