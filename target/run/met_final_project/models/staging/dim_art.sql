
  
    

create or replace transient table DBT_DB.MET_OBJECTS.dim_art
    
    
    
    
    

    as (-- models/marts/dim_articles.sql
SELECT
    OBJECT_ID as object_id,
    IS_HIGHLIGHT as isHighlight,
    IS_PUBLIC_DOMAIN as isPublicDomain,
    OBJECT_NAME as objectName,
    title,
    culture,
    ARTIST_ALPHA_SORT as artistAlphaSort,
    OBJECT_BEGIN_DATE as objectBeginDate,
    OBJECT_END_DATE as objectEndDate,
    medium,
    dimensions,
    classification,
    department
FROM 
    fivetran.S3.RAW_METOBJECTS
WHERE 
    OBJECT_ID IS NOT NULL
    )
;


  