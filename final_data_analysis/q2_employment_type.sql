@"
-- Análisis 2: Distribución de empleados por tipo de empleo (Full-Time vs Part-Time)
SELECT 
    employment_type,
    COUNT(*) as cantidad,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM dim_employees), 2) as porcentaje
FROM dim_employees
GROUP BY employment_type
ORDER BY cantidad DESC;
"@ | Out-File -FilePath final_data_analysis\q2_employment_type.sql -Encoding utf8