
    
    

with all_values as (

    select
        isPublicDomain as value_field,
        count(*) as n_records

    from DBT_DB.MET_OBJECTS.dim_art
    group by isPublicDomain

)

select *
from all_values
where value_field not in (
    '0','1'
)


