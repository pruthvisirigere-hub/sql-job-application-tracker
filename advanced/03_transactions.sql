-- Start a transaction
BEGIN;

-- Update an application status
UPDATE applications
SET status = 'Interview'
WHERE application_id = 1;

-- Check the updated record
SELECT *
FROM applications
WHERE application_id = 1;

-- Save the changes permanently
COMMIT;