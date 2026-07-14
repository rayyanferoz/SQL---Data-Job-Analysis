WITH top_paying_jobs AS (

SELECT
    job_id,
    job_title,
    salary_year_avg,
    name AS company_name
FROM    
    job_postings_fact as job_post
LEFT JOIN company_dim as company ON job_post.company_id = company.company_id
WHERE 
    job_title_short = 'Data Analyst' AND job_location = 'Anywhere' AND salary_year_avg IS NOT Null
ORDER BY
    salary_year_avg desc
LIMIT 10
)

SELECT 
    top_paying_jobs.*,
    skills
FROM top_paying_jobs
INNER JOIN skills_job_dim as skills_job ON skills_job.job_id = top_paying_jobs.job_id
INNER JOIN skills_dim as skills ON skills.skill_id = skills_job.skill_id

ORDER BY
    salary_year_avg DESC