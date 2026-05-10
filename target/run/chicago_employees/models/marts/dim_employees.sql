
  
    
    

    create  table
      "chicago_employees"."main"."dim_employees__dbt_tmp"
  
    as (
      select
    md5(cast(coalesce(cast(name as TEXT), '_dbt_utils_surrogate_key_null_') || '-' || coalesce(cast(job_title as TEXT), '_dbt_utils_surrogate_key_null_') as TEXT)) as employee_key,
    name,
    job_title,
    department,
    employment_type,
    case
        when pay_frequency = 'Salary' then annual_salary
        when pay_frequency = 'Hourly' then (hourly_rate * typical_hours * 52)
        else null
    end as annualized_salary
from "chicago_employees"."main"."stg_employees"
where name is not null
    );
  
  