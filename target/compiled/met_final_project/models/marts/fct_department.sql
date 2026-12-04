-- models/staging/stg_articles.sql
SELECT 
    department,
    COUNT(object_id) as objectsCount,
    MIN(objectBeginDate) as departmentDateRangeBegin,
    MAX(objectEndDate) as departmentDateRangeEnd
FROM DBT_DB.MET_OBJECTS.dim_art
WHERE department IS NOT NULL
GROUP BY department