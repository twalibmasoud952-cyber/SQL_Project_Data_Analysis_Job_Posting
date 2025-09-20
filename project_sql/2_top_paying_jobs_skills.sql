/*
Question: What are the skills required for the top-paying data analyst jobs
- Use the top paying data-analyst jobs from the first query
- Add the specific skills required for the roles
- Why? It shows the top-paying jobs on demand skills to meet their requierments 
*/

WITH top_paying_jobs AS (
    SELECT
        job_id,
        job_title,
        cd.name company_name,
        salary_year_avg
    FROM job_postings_fact jpf
    LEFT JOIN company_dim cd
        ON jpf.company_id = cd.company_id
    WHERE job_title = 'Data Analyst' AND
        salary_year_avg IS NOT NULL AND
        job_location = 'Anywhere'
    ORDER BY salary_year_avg DESC
    LIMIT 10
)

SELECT
    tpj.*,
    sd.skills
FROM top_paying_jobs tpj
INNER JOIN skills_job_dim sjd
    ON tpj.job_id = sjd.job_id
INNER JOIN skills_dim sd
    ON sjd.skill_id = sd.skill_id
ORDER BY tpj.salary_year_avg DESC;


/*


Below is the result in JSON
[
  {
    "job_id": 1246069,
    "job_title": "Data Analyst",
    "company_name": "Plexus Resource Solutions",
    "salary_year_avg": "165000.0",
    "skills": "python"
  },
  {
    "job_id": 1246069,
    "job_title": "Data Analyst",
    "company_name": "Plexus Resource Solutions",
    "salary_year_avg": "165000.0",
    "skills": "mysql"
  },
  {
    "job_id": 1246069,
    "job_title": "Data Analyst",
    "company_name": "Plexus Resource Solutions",
    "salary_year_avg": "165000.0",
    "skills": "aws"
  },
  {
    "job_id": 712473,
    "job_title": "Data Analyst",
    "company_name": "Get It Recruit - Information Technology",
    "salary_year_avg": "165000.0",
    "skills": "sql"
  },
  {
    "job_id": 712473,
    "job_title": "Data Analyst",
    "company_name": "Get It Recruit - Information Technology",
    "salary_year_avg": "165000.0",
    "skills": "python"
  },
  {
    "job_id": 712473,
    "job_title": "Data Analyst",
    "company_name": "Get It Recruit - Information Technology",
    "salary_year_avg": "165000.0",
    "skills": "r"
  },
  {
    "job_id": 712473,
    "job_title": "Data Analyst",
    "company_name": "Get It Recruit - Information Technology",
    "salary_year_avg": "165000.0",
    "skills": "sas"
  },
  {
    "job_id": 712473,
    "job_title": "Data Analyst",
    "company_name": "Get It Recruit - Information Technology",
    "salary_year_avg": "165000.0",
    "skills": "matlab"
  },
  {
    "job_id": 712473,
    "job_title": "Data Analyst",
    "company_name": "Get It Recruit - Information Technology",
    "salary_year_avg": "165000.0",
    "skills": "pandas"
  },
  {
    "job_id": 712473,
    "job_title": "Data Analyst",
    "company_name": "Get It Recruit - Information Technology",
    "salary_year_avg": "165000.0",
    "skills": "tableau"
  },
  {
    "job_id": 712473,
    "job_title": "Data Analyst",
    "company_name": "Get It Recruit - Information Technology",
    "salary_year_avg": "165000.0",
    "skills": "looker"
  },
  {
    "job_id": 712473,
    "job_title": "Data Analyst",
    "company_name": "Get It Recruit - Information Technology",
    "salary_year_avg": "165000.0",
    "skills": "sas"
  },
  {
    "job_id": 456042,
    "job_title": "Data Analyst",
    "company_name": "Get It Recruit - Healthcare",
    "salary_year_avg": "151500.0",
    "skills": "sql"
  },
  {
    "job_id": 456042,
    "job_title": "Data Analyst",
    "company_name": "Get It Recruit - Healthcare",
    "salary_year_avg": "151500.0",
    "skills": "python"
  },
  {
    "job_id": 456042,
    "job_title": "Data Analyst",
    "company_name": "Get It Recruit - Healthcare",
    "salary_year_avg": "151500.0",
    "skills": "r"
  },
  {
    "job_id": 405581,
    "job_title": "Data Analyst",
    "company_name": "CyberCoders",
    "salary_year_avg": "145000.0",
    "skills": "python"
  },
  {
    "job_id": 405581,
    "job_title": "Data Analyst",
    "company_name": "CyberCoders",
    "salary_year_avg": "145000.0",
    "skills": "java"
  },
  {
    "job_id": 405581,
    "job_title": "Data Analyst",
    "company_name": "CyberCoders",
    "salary_year_avg": "145000.0",
    "skills": "r"
  },
  {
    "job_id": 405581,
    "job_title": "Data Analyst",
    "company_name": "CyberCoders",
    "salary_year_avg": "145000.0",
    "skills": "javascript"
  },
  {
    "job_id": 405581,
    "job_title": "Data Analyst",
    "company_name": "CyberCoders",
    "salary_year_avg": "145000.0",
    "skills": "c++"
  },
  {
    "job_id": 405581,
    "job_title": "Data Analyst",
    "company_name": "CyberCoders",
    "salary_year_avg": "145000.0",
    "skills": "tableau"
  },
  {
    "job_id": 405581,
    "job_title": "Data Analyst",
    "company_name": "CyberCoders",
    "salary_year_avg": "145000.0",
    "skills": "power bi"
  },
  {
    "job_id": 405581,
    "job_title": "Data Analyst",
    "company_name": "CyberCoders",
    "salary_year_avg": "145000.0",
    "skills": "qlik"
  },
  {
    "job_id": 479485,
    "job_title": "Data Analyst",
    "company_name": "Level",
    "salary_year_avg": "145000.0",
    "skills": "sql"
  },
  {
    "job_id": 479485,
    "job_title": "Data Analyst",
    "company_name": "Level",
    "salary_year_avg": "145000.0",
    "skills": "python"
  },
  {
    "job_id": 479485,
    "job_title": "Data Analyst",
    "company_name": "Level",
    "salary_year_avg": "145000.0",
    "skills": "r"
  },
  {
    "job_id": 479485,
    "job_title": "Data Analyst",
    "company_name": "Level",
    "salary_year_avg": "145000.0",
    "skills": "golang"
  },
  {
    "job_id": 479485,
    "job_title": "Data Analyst",
    "company_name": "Level",
    "salary_year_avg": "145000.0",
    "skills": "elasticsearch"
  },
  {
    "job_id": 479485,
    "job_title": "Data Analyst",
    "company_name": "Level",
    "salary_year_avg": "145000.0",
    "skills": "aws"
  },
  {
    "job_id": 479485,
    "job_title": "Data Analyst",
    "company_name": "Level",
    "salary_year_avg": "145000.0",
    "skills": "bigquery"
  },
  {
    "job_id": 479485,
    "job_title": "Data Analyst",
    "company_name": "Level",
    "salary_year_avg": "145000.0",
    "skills": "gcp"
  },
  {
    "job_id": 479485,
    "job_title": "Data Analyst",
    "company_name": "Level",
    "salary_year_avg": "145000.0",
    "skills": "pandas"
  },
  {
    "job_id": 479485,
    "job_title": "Data Analyst",
    "company_name": "Level",
    "salary_year_avg": "145000.0",
    "skills": "scikit-learn"
  },
  {
    "job_id": 479485,
    "job_title": "Data Analyst",
    "company_name": "Level",
    "salary_year_avg": "145000.0",
    "skills": "looker"
  },
  {
    "job_id": 479485,
    "job_title": "Data Analyst",
    "company_name": "Level",
    "salary_year_avg": "145000.0",
    "skills": "kubernetes"
  },
  {
    "job_id": 1090975,
    "job_title": "Data Analyst",
    "company_name": "Uber",
    "salary_year_avg": "140500.0",
    "skills": "sql"
  },
  {
    "job_id": 1090975,
    "job_title": "Data Analyst",
    "company_name": "Uber",
    "salary_year_avg": "140500.0",
    "skills": "python"
  },
  {
    "job_id": 1090975,
    "job_title": "Data Analyst",
    "company_name": "Uber",
    "salary_year_avg": "140500.0",
    "skills": "r"
  },
  {
    "job_id": 1090975,
    "job_title": "Data Analyst",
    "company_name": "Uber",
    "salary_year_avg": "140500.0",
    "skills": "swift"
  },
  {
    "job_id": 1090975,
    "job_title": "Data Analyst",
    "company_name": "Uber",
    "salary_year_avg": "140500.0",
    "skills": "excel"
  },
  {
    "job_id": 1090975,
    "job_title": "Data Analyst",
    "company_name": "Uber",
    "salary_year_avg": "140500.0",
    "skills": "tableau"
  },
  {
    "job_id": 1090975,
    "job_title": "Data Analyst",
    "company_name": "Uber",
    "salary_year_avg": "140500.0",
    "skills": "looker"
  },
  {
    "job_id": 1482852,
    "job_title": "Data Analyst",
    "company_name": "Overmind",
    "salary_year_avg": "138500.0",
    "skills": "sql"
  },
  {
    "job_id": 1482852,
    "job_title": "Data Analyst",
    "company_name": "Overmind",
    "salary_year_avg": "138500.0",
    "skills": "python"
  },
  {
    "job_id": 479965,
    "job_title": "Data Analyst",
    "company_name": "InvestM Technology LLC",
    "salary_year_avg": "135000.0",
    "skills": "sql"
  },
  {
    "job_id": 479965,
    "job_title": "Data Analyst",
    "company_name": "InvestM Technology LLC",
    "salary_year_avg": "135000.0",
    "skills": "excel"
  },
  {
    "job_id": 479965,
    "job_title": "Data Analyst",
    "company_name": "InvestM Technology LLC",
    "salary_year_avg": "135000.0",
    "skills": "power bi"
  },
  {
    "job_id": 1326467,
    "job_title": "Data Analyst",
    "company_name": "EPIC Brokers",
    "salary_year_avg": "135000.0",
    "skills": "excel"
  }
]
*/