SELECT 
    skills,
    ROUND(avg(salary_year_avg), 0) AS avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim as skills_job ON skills_job.job_id = job_postings_fact.job_id
INNER JOIN skills_dim as skills ON skills.skill_id = skills_job.skill_id
WHERE
    job_title_short = 'Data Analyst' AND salary_year_avg IS NOT Null
GROUP BY
    skills
ORDER BY    
    avg_salary DESC
LIMIT 25