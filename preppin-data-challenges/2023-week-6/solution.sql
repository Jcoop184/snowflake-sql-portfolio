with mobile_app_unpivot as (
select 
    customer_id,
    split_part(survey_q, '___', 2) survey_question,
    mobile_app_ratings,
from
    pd2023_wk06_dsb_customer_survey
unpivot(
    mobile_app_ratings for survey_q in (mobile_app___ease_of_use, mobile_app___ease_of_access, mobile_app___navigation, mobile_app___likelihood_to_recommend)
) as unpvt

),

online_unpivot as (
select 
    customer_id,
    split_part(survey_q, '___', 2) survey_question,
    online_int_ratings,
from
    pd2023_wk06_dsb_customer_survey
unpivot(
    online_int_ratings for survey_q in (online_interface___ease_of_use, online_interface___ease_of_access, online_interface___navigation, online_interface___likelihood_to_recommend)
) as unpvt

),

joined_tables as (
select
    t1.customer_id,
    t1.survey_question,
    t1.mobile_app_ratings,
    t2.online_int_ratings
from 
    mobile_app_unpivot t1
join 
    online_unpivot t2
on
    t1.customer_id = t2.customer_id and t1.survey_question = t2.survey_question
),

preferences as (
select
    customer_id,
    avg(mobile_app_ratings) as mobile_avg,
    avg(online_int_ratings) as online_avg,
    case 
        when mobile_avg - online_avg >= 2 then 'Mobile App Superfan'
        when mobile_avg - online_avg >= 1 then 'Mobile App Fan'
        when mobile_avg - online_avg <= -2 then 'Online Interface Superfan'
        when mobile_avg - online_avg <= -1 then 'Online Interface Fan'
        else 'Neutral' end as preference
from 
    joined_tables
group by
    customer_id
)

select
    preference,
    round( count(distinct customer_id) / (select count(*) from pd2023_wk06_dsb_customer_survey), 3)*100 pct_of_total
from 
    preferences
group by 
    preference;
