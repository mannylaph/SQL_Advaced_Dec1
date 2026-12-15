
WITH total_jobs as (
    SELECT
    sjd.skill_id,
    count(*) total_post
FROM skills_job_dim  sjd INNER JOIN job_postings_fact jpf ON sjd.job_id = jpf.job_id
WHERE jpf.job_title_short = 'Data Analyst'
GROUP BY 1
)

Select
    sd.skills,
    tj.total_post


from skills_dim sd INNER JOIN total_jobs tj ON
sd.skill_id=tj.skill_id
ORDER BY 2 DESC
LIMIT 5


WITH job_posting as (
    SELECT
    cd.name company_name,
    count(*) postings

FROM job_postings_fact jpf INNER JOIN company_dim cd ON jpf.company_id = cd.company_id
GROUP BY 1
ORDER BY postings DESC
)

SELECT 
    company_name,
    postings,

    CASE
        when postings <10 then 'Small'
        when postings between 10 and 50 then 'Medium'
        else 'Large'
    END category
FROM job_posting

create table january_jobs as(
    SELECT
        *
    FROM
        job_postings_fact
        WHERE Extract(month from job_posted_date) = 1
)



SELECT
    quarter_one_jobs.job_title_short,
    quarter_one_jobs.job_location,
    quarter_one_jobs.job_via,
    quarter_one_jobs.salary_year_avg,
    quarter_one_jobs.job_posted_date :: date
FROM(
    SELECT
*
FROM
    january_jobs

union all

SELECT
*
FROM
    february_jobs

union all
SELECT
*
FROM
    march_jobs
) as quarter_one_jobs
WHERE quarter_one_jobs.salary_year_avg >70000
ORDER BY quarter_one_jobs.salary_year_avg DESC

