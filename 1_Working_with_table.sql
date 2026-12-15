CREATE TABLE job_applied(
    job_id INT,
    application_sent_date DATE,
    custom_resume BOOLEAN,
    resume_file_name VARCHAR(255),
    cover_letter_sent BOOLEAN,
    cover_letter_file_name VARCHAR(255),
    status VARCHAR(50)
    
);

DROP TABLE job_applied;

INSERT INTO job_applied(
    job_id,
    application_sent_date,
    custom_resume,
    resume_file_name,
    cover_letter_sent,
    cover_letter_file_name,
    status
)

VALUES
    (
        1,
        '2024-02-01',
        true,
        'resume_01.pdf',
        true,
        'cover_letter_01.pdf',
        'submitted'
        ),
          (
        2,
        '2025-08-10',
        false,
        Null,
        true,
        'cover_letter_02.pdf',
        'rejected'
        ),
          (
        1,
        '2020-02-09',
        true,
        'resume_03.pdf',
        true,
        'cover_letter_03.pdf',
        'submitted'
        ),
          (
        1,
        '2026-10-10',
        false,
        Null,
        false,
        null,
        'rejected'
        );

SELECT
    *
FROM
    job_applied;


UPDATE  job_applied
SET job_id = 3
WHERE application_sent_date = '2020-02-09';

ALTER TABLE job_applied
ADD COLUMN contact VARCHAR(50);

UPDATE job_applied
set contact = 'salim'
WHERE job_id = 1;

UPDATE job_applied
set contact = 'bolu'
WHERE job_id = 2;

UPDATE job_applied
set contact = 'heritage'
WHERE job_id = 3;

UPDATE job_applied
set contact = 'malik'
WHERE job_id = 4;

ALTER TABLE job_applied
RENAME COLUMN contact to contact_name;

SELECT *
FROM job_applied;

ALTER TABLE job_applied
ALTER COLUMN contact_name TYPE INT

ALTER TABLE job_applied
DROP COLUMN contact_name;