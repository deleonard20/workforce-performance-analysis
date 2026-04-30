-- Create View Employee Perfomance
CREATE view employee_performance AS
SELECT
    p.Employee_ID,
    p.Gender,
    p.Age,
    p.Education_Level,
    p.Monthly_Salary,
    p.Years_At_Company,
    w.Department,hr_perfomance.employee_performance,
    w.Job_Title,
    w.Performance_Score,
    w.Work_Hours_Per_Week,
    w.Overtime_Hours,
    w.Training_Hours,
    w.Sick_Days,
    w.Promotions,
    w.Employee_Satisfaction_Score,
    CASE
        WHEN w.Performance_Score >= 4 THEN 'High Performer'
        ELSE 'Low Performer'
    END AS Performance_Category,
    CASE
        WHEN w.Overtime_Hours > 10 THEN 'High Overtime'
        ELSE 'Normal Overtime'
    END AS Overtime_Category,
    CASE
        WHEN p.Monthly_Salary < 5000 THEN 'Below $5K'
        WHEN p.Monthly_Salary < 6000 THEN '$5K - $6K'
        WHEN p.Monthly_Salary < 7000 THEN '$6K - $7K'
        WHEN p.Monthly_Salary < 8000 THEN '$7K - $8K'
        ELSE '5. $8K - $9K'
    END AS Salary_Band
FROM
    employee_profile_c p
LEFT JOIN
    employee_workload_c w ON p.Employee_ID = w.Employee_ID;

-- Performance Distribution per Department
SELECT
    Department,
    Performance_Category,
    COUNT(*) AS total_employees,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(PARTITION BY Department), 2) AS percentage
FROM employee_performance
GROUP BY Department, Performance_Category
ORDER BY Department, Performance_Category, percentage desc;

-- Training Impact ON Training hours
SELECT
    Performance_Category,
    COUNT(*) AS total_employees,
    ROUND(AVG(Training_Hours), 2) AS avg_training_hours,
    ROUND(MIN(Training_Hours), 2) AS min_training_hours,
    ROUND(MAX(Training_Hours), 2) AS max_training_hours
FROM employee_performance
GROUP BY Performance_Category
ORDER BY avg_training_hours DESC;

-- Workload and Burnout
SELECT
    Performance_Category,
    COUNT(*) AS total_employees,
    -- Work Hours
    ROUND(AVG(Work_Hours_Per_Week), 2) AS avg_work_hours,
    ROUND(MIN(Work_Hours_Per_Week), 2) AS min_work_hours,
    ROUND(MAX(Work_Hours_Per_Week), 2) AS max_work_hours,
    -- Overtime
    ROUND(AVG(Overtime_Hours), 2) AS avg_overtime_hours,
    -- Sick Days (burnout indicator)
    ROUND(AVG(Sick_Days), 2) AS avg_sick_days
FROM employee_performance
GROUP BY Performance_Category
ORDER BY avg_work_hours DESC;

-- Perfomance Satisfaction
SELECT
    Performance_Category,
    COUNT(*) AS total_employees,
    -- Employee Satisfaction
    ROUND(AVG(Employee_Satisfaction_Score), 2) AS avg_satisfaction,
    ROUND(MIN(Employee_Satisfaction_Score), 2) AS min_satisfaction,
    ROUND(MAX(Employee_Satisfaction_Score), 2) AS max_satisfaction,
    -- Promotions
    ROUND(AVG(Promotions), 2) AS avg_promotions
FROM employee_performance
GROUP BY Performance_Category
ORDER BY avg_satisfaction DESC;

-- Monthly Income
SELECT
    Department,
    Performance_Category,
    COUNT(*) AS total_employees,
    ROUND(AVG(Monthly_Salary), 2) AS avg_monthly_salary,
    ROUND(MIN(Monthly_Salary), 2) AS min_monthly_salary,
    ROUND(MAX(Monthly_Salary), 2) AS max_monthly_salary
FROM employee_performance
GROUP BY Department, Performance_Category
ORDER BY Department, avg_monthly_salary DESC;


