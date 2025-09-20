/*
Answer: What are the top paying Data Analyst jobs based on skills
- Look at the average salary associated to every skill for Data Analyst positions
- Focues on the roles with specified salaries, regardles of location
- Why? it reveals the different skills impact salary levels for Data Analysts and
    helps identify the most financially rewarding skills to acquire or improve
*/;

SELECT
    skills,
    ROUND(AVG(salary_year_avg), 0) AS avg_salary
FROM job_postings_fact jpf
INNER JOIN skills_job_dim sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim sd
    ON sjd.skill_id = sd.skill_id
WHERE job_title_short = 'Data Analyst' AND
    job_work_from_home = TRUE
GROUP BY skills
HAVING AVG(salary_year_avg) IS NOT NULL
ORDER BY avg_salary DESC
LIMIT 25;
