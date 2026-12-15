SELECT * FROM skills_job_dim
LIMIT 10;


SELECT count(*) FROM company_dim;
SELECT count(*) FROM job_postings_fact;
SELECT count(*) FROM skills_dim;
SELECT count(*) from skills_job_dim;


SELECT job_posted_date
FROM job_postings_fact
LIMIT 10;

SELECT '2026-07-12':: Date;

SELECT
    '123':: INT,
    'true':: Boolean,
    '3.12':: Real;

SELECT
    job_title_short as title,
    job_location as location,
    job_posted_date at time zone 'UTC' as date_NG,
     job_posted_date at time zone 'UTC' at time zone 'EST' as date_US,
    EXTRACT(MONTH FROM job_posted_date) as date_month,
     EXTRACT(YEAR FROM job_posted_date) as date_year

FROM
    job_postings_fact
    limit 10;



SELECT
    EXTRACT(MONTH from job_posted_date) as MONTH,
    count(job_id) as job_counts
from
    job_postings_fact
GROUP BY MONTH
ORDER BY job_counts desc
    ;