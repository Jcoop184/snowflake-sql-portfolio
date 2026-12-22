-- I only did the first 5 months
select
    id, Joining_Date, "Account Type", "Date of Birth"::date date_of_birth, "Ethnicity", 
from
(
select
    id, demographic, value, date_from_parts(2023, 1, joining_day) as Joining_Date
from
    pd2023_wk04_january

union all

select
    id, demographic, value, date_from_parts(2023, 2, joining_day) as Joining_Date
from
    pd2023_wk04_february

union all

select
    id, demographic, value, date_from_parts(2023, 3, joining_day) as Joining_Date
from
    pd2023_wk04_march
union all
select
    id, demographic, value, date_from_parts(2023, 4, joining_day) as Joining_Date
from
    pd2023_wk04_april
union all
select
    id, demographic, value, date_from_parts(2023, 5, joining_day) as Joining_Date
from
    pd2023_wk04_may
) pivot_table
pivot(min(value) for demographic in ('Ethnicity' as "Ethnicity", 'Date of Birth' as "Date of Birth", 'Account Type' as "Account Type"))
qualify row_number() over (partition by id order by Joining_Date) = 1
