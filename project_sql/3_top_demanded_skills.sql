/*
Question: What are the most on demand skills for data analyst
- join job postings to iner join similar to query 2
- Identify the top 5 on demand skills for data analyst
- Focus on all job postingd
- Why? Retrieves the top 5 skills on demand in the job market
        providing insights for the most valuable skills job seekers
*/


SELECT
    skills,
    COUNT(sjd.job_id) AS demand_count
FROM job_postings_fact jpf
INNER JOIN skills_job_dim sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim sd
    ON sjd.skill_id = sd.skill_id
WHERE job_title_short = 'Data Analyst'
GROUP BY skills
ORDER BY demand_count DESC
LIMIT 5;
