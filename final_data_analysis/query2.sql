-- Distribución de empleados por tipo de jornada (Full-Time vs Part-Time)
SELECT 
    employment_type,
    COUNT(*) AS total,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM dim_employees), 2) AS percentage
FROM dim_employees
GROUP BY employment_type;