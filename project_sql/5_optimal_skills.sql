WITH skills_demand AS (
SELECT 
    skills_dim.skills,
    skills_dim.skill_id,
    count(skills_job_dim.job_id) AS demand
FROM job_postings_fact
INNER JOIN skills_job_dim ON skills_job_dim.job_id = job_postings_fact.job_id
INNER JOIN skills_dim ON skills_dim.skill_id = skills_job_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' AND job_work_from_home = true AND salary_year_avg IS NOT Null
GROUP BY
    skills_dim.skill_id
)

,average_salary AS (
SELECT 
    skills_job_dim.skill_id,
    ROUND(avg(job_postings_fact.salary_year_avg), 0) AS avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON skills_job_dim.job_id = job_postings_fact.job_id
INNER JOIN skills_dim ON skills_dim.skill_id = skills_job_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' AND job_work_from_home = true
GROUP BY
    skills_job_dim.skill_id
)

SELECT
skills_demand.skill_id,
skills_demand.skills,
demand,
avg_salary
FROM    
    skills_demand
INNER JOIN 
    average_salary ON skills_demand.skill_id = average_salary.skill_id
WHERE 
    demand > 10
ORDER BY    
    demand DESC,
    avg_salary DESC
LIMIT 30;