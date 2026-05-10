-- Top 10 departamentos con mayor salario anualizado promedio
SELECT 
    department,
    COUNT(*) AS total_employees,
    ROUND(AVG(annualized_salary), 2) AS avg_annualized_salary
FROM dim_employees
WHERE annualized_salary IS NOT NULL
GROUP BY department
ORDER BY avg_annualized_salary DESC
LIMIT 10;