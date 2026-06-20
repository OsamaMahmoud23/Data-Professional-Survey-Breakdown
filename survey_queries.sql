-- 1. Total Survey Takers and Average Age (Matches: 630 and 29.87)
SELECT 
    COUNT(survey_id) AS total_survey_takers,
    ROUND(AVG(age), 2) AS average_age
FROM data_professional_survey;


-- 2. Average Salary by Job Title (Ordered highest to lowest for the bar chart)
SELECT 
    job_title,
    ROUND(AVG(salary), 2) AS average_salary
FROM data_professional_survey
GROUP BY job_title
ORDER BY average_salary DESC;


-- 3. Top Programming Languages by Count of Voters (Matches the Python/R chart)
SELECT 
    favorite_language,
    COUNT(survey_id) AS count_of_voters
FROM data_professional_survey
GROUP BY favorite_language
ORDER BY count_of_voters DESC;


-- 4. Career Entry Difficulty Breakdown (Matches the Donut Chart percentages)
SELECT 
    entry_difficulty,
    COUNT(survey_id) AS respondent_count,
    ROUND((COUNT(survey_id) * 100.0 / (SELECT COUNT(*) FROM data_professional_survey)), 2) AS percentage
FROM data_professional_survey
GROUP BY entry_difficulty
ORDER BY respondent_count DESC;


-- 5. Overall Satisfaction Metrics (Matches the Gauge charts: 4.27 and 5.74)
SELECT 
    ROUND(AVG(salary_happiness), 2) AS avg_happiness_with_salary,
    ROUND(AVG(work_life_happiness), 2) AS avg_happiness_with_work_life
FROM data_professional_survey;
