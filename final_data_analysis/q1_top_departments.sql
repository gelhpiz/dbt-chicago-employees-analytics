@"
-- Análisis 1: Departamentos con mayor salario anualizado promedio
SELECT 
    department,
    COUNT(*) as total_empleados,
    ROUND(AVG(annualized_salary), 2) as salario_promedio
FROM dim_employees
WHERE annualized_salary IS NOT NULL
GROUP BY department
ORDER BY salario_promedio DESC
LIMIT 10;
"@ | Out-File -FilePath final_data_analysis\q1_top_departments.sql -Encoding utf8
