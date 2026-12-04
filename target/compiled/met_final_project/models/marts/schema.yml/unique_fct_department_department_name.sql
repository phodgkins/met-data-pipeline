
    
    

select
    department_name as unique_field,
    count(*) as n_records

from DBT_DB.MET_OBJECTS.fct_department
where department_name is not null
group by department_name
having count(*) > 1


