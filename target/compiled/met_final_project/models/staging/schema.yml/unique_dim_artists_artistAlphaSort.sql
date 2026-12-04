
    
    

select
    artistAlphaSort as unique_field,
    count(*) as n_records

from DBT_DB.MET_OBJECTS.dim_artists
where artistAlphaSort is not null
group by artistAlphaSort
having count(*) > 1


