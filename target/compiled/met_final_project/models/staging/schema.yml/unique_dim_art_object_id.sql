
    
    

select
    object_id as unique_field,
    count(*) as n_records

from DBT_DB.MET_OBJECTS.dim_art
where object_id is not null
group by object_id
having count(*) > 1


