SELECT
    count(*) No_of_rows
FROM
    skills_job_dim;


SELECT
    job_posted_date date ,
    EXTRACT(MONTH from job_posted_date) as Month,
    EXTRACT(YEAR from job_posted_date) as YEAR

FROM job_postings_fact
LIMIT 20;


SELECT
    EXTRACT(MONTH from job_posted_date) Month_num,
    count(job_id) job_postings
FROM
    job_postings_fact
GROUP BY Month_num,job_title_short
HAVING job_title_short = 'Data Engineer'
ORDER BY job_postings DESC;