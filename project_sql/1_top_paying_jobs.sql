/*
Question: What are the top paying jobs?
- Identify the top 10 high-paying Data Analyst jobs that are available remotely
- specifies on job postings with specified salaries (remove nulls)
- Why? highlight the top paying opportunities for Data Analyst ofering insights itno employment 
*/

SELECT
    job_id,
    job_title,
    job_location,
    cd.name company_name,
    salary_year_avg
FROM job_postings_fact jpf
LEFT JOIN company_dim cd
    ON jpf.company_id = cd.company_id
WHERE job_title = 'Data Analyst' AND
    salary_year_avg IS NOT NULL AND
    job_location LIKE '%Anywhere%'
ORDER BY salary_year_avg DESC
LIMIT 10;