
  
    

create or replace transient table DBT_DB.MET_OBJECTS.dim_artists
    
    
    
    
    

    as (-- models/marts/fct_weather.sql
SELECT DISTINCT
    ARTIST_ALPHA_SORT as artistAlphaSort,
    ARTIST_DISPLAY_NAME as artistName,
    ARTIST_NATIONALITY as artistNationality,
    ARTIST_BEGIN_DATE as artistBeginDate,
    ARTIST_END_DATE as artistEndDate
FROM 
    fivetran.S3.RAW_METOBJECTS
WHERE
    ARTIST_ALPHA_SORT IS NOT NULL
    )
;


  