SELECT
count(jpf.job_id) posted_jobs,
CASE
    WHEN jpf.job_health_insurance = TRUE THEN 'has_insurance'
    ELSE 'no_insurance'
END insurance_category
FROM
job_postings_fact jpf LEFT JOIN
company_dim cd on jpf.company_id = cd.company_id
WHERE job_country = 'United Kingdom'
GROUP BY 2;

SELECT
job_title,
salary_year_avg,
CASE
    WHEN salary_year_avg > 300000 THEN 'high'
    WHEN salary_year_avg >=100000 THEN 'standard'
    ELSE 'low'
END salary_bucket,
job_country
FROM
job_postings_fact
WHERE job_title like '%Data Analyst%' AND salary_year_avg is NOT NULL
ORDER BY salary_year_avg DESC;


SELECT  
    *
FROM(SELECT
    *
    FROM
    job_postings_fact
    WHERE job_title_short = 'Data Analyst' AND
    jo
)jan_Data_Analyst_jobs

SELECT  
    job_title_short,
    job_location,
    salary_year_avg
FROM
    job_postings_fact
WHERE job_via IN(
    SELECT
        job_via
    FROM job_postings_fact
    WHERE job_via = 'via LinkedIn'
)


SELECT
    job_title_short,
    salary_year_avg,
    (SELECT avg(salary_year_avg) FROM job_postings_fact )avg_salary
    FROM
        job_postings_fact
        WHERE salary_year_avg is not null;

SELECT
    job_title_short,
    salary_year_avg
FROM
    job_postings_fact
WHERE salary_year_avg > (SELECT avg(salary_year_avg) FROM job_postings_fact)

DROP Table march_jobs;


WITH main_query AS(
    SELECT
        *
    FROM
        job_postings_fact
)

Select 
job_posted_date
FROM main_query
WHERE extract(Month from job_posted_date) =1
LIMIT 10

WITH one_big_table AS(
    SELECT
        jpf.job_id id ,
        jpf.job_title_short title,
        cd.name company,
        --sjd.*,
        sd.skills skills , 
        jpf.job_via platform
    FROM job_postings_fact jpf LEFT JOIN
    company_dim cd on jpf.company_id = cd.company_id LEFT JOIN
    skills_job_dim sjd on jpf.job_id = sjd.job_id LEFT JOIN
    skills_dim sd on sjd.skill_id = sd.skill_id
    
    
)

SELECT
    id,
    title,
    company,
    skills,
    platform
from one_big_table
where platform = 'via LinkedIn'
;

select *
from skills_dim
limit 10

create schema Projects;

drop schema Projects;
drop table projects.jobs

create table projects.jobs(
    job_id int primary key,
    job_title varchar(50)
);