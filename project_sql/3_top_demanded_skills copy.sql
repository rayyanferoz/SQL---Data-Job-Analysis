SELECT 
    skills,
    count(skills_job.job_id) AS demand
FROM job_postings_fact
INNER JOIN skills_job_dim as skills_job ON skills_job.job_id = job_postings_fact.job_id
INNER JOIN skills_dim as skills ON skills.skill_id = skills_job.skill_id
WHERE
    job_title_short = 'Data Analyst' AND job_work_from_home = true
GROUP BY
    skills
ORDER BY    
    demand DESC
LIMIT 5