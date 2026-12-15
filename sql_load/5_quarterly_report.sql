
CREATE view quarterly_report as(
    SELECT
    quarterly_jobs.job_title_short,
    quarterly_jobs.job_location,
    quarterly_jobs.job_via,
    quarterly_jobs.salary_year_avg
FROM

    (SELECT
            *
        FROM january_jobs

    UNION ALL

    SELECT
            *
        FROM february_jobs

    UNION ALL

    SELECT
            *
        FROM
            march_jobs) as quarterly_jobs
            WHERE quarterly_jobs.salary_year_avg is NOT NULL and quarterly_jobs.salary_year_avg > 70000 AND quarterly_jobs.job_title_short = 'Data Analyst'
            ORDER BY salary_year_avg DESC
    )

    SELECT 
        job_via,
        count(*)
    from quarterly_report
    group by 1
    ORDER by 2 DESC
