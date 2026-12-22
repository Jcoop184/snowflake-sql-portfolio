-- Part A

select
    t1.*,
    t2.plan_name,
    t2.price
from
   cs3_foodie_fi.subscriptions t1 
join
    cs3_foodie_fi.plans t2 on t1.plan_id = t2.plan_id 
where 
    t1.customer_id < 20 and t1.customer_id not between 3 and 10 and t1.customer_id not in (12, 14, 17);

/* customer 1: joined august 2020 and upgraded to the basic plan after the free trial ended
customer 2: joined sept 2020 and upgraded to the pro annual after the trial */

-- Part B

-- Q1: How many customers has Foodie-Fi ever had?
select
    count(distinct customer_id) total_customers_ever
from 
    cs3_foodie_fi.subscriptions;
    
-- Q2: What is the monthly distribution of trial plan start_date values for our dataset - use the start of the month as the group by value
select 
    date_from_parts(year(start_date), month(start_date), 1) month,
    count(customer_id) num_on_free_trial
from 
    cs3_foodie_fi.subscriptions
where
    plan_id = 0
group by month;

--Q3: What plan start_date values occur after the year 2020 for our dataset? Show the breakdown by count of events for each plan_name
select
    p.plan_name,
    count(distinct s.customer_id)
from
    cs3_foodie_fi.subscriptions s
join cs3_foodie_fi.plans p on s.plan_id = p.plan_id 
where
    year(start_date) > 2020
group by
    p.plan_name;

--Q4: What is the customer count and percentage of customers who have churned rounded to 1 decimal place?
select
    count(distinct customer_id) total_chruned,
    round( (count(distinct customer_id) / (select count(distinct customer_id) from cs3_foodie_fi.subscriptions)), 1) percent_churned
from
    cs3_foodie_fi.subscriptions
where
    plan_id = 4;

--Q5: How many customers have churned straight after their initial free trial - what percentage is this rounded to the nearest whole number?
with ft_only as(
select
    t1.customer_id,
    t1.plan_id first_plan,
    t1.start_date join_date,
    t2.start_date cancellation_date,
    t2.plan_id
from cs3_foodie_fi.subscriptions t1
join (select * from cs3_foodie_fi.subscriptions qualify row_number() over (partition by customer_id order by customer_id asc) = 2) t2 on t1.customer_id = t2.customer_id
where datediff(day, t1.start_date, t2.start_date) = 7 and t2.plan_id = 4
group by all
having min(t1.plan_id) = 0
order by customer_id asc
)

select
    count(distinct customer_id) num_cancelled_after_trial,
    round( (count(distinct customer_id) / (select count(distinct customer_id) from cs3_foodie_fi.subscriptions)), 2 ) as percent_churned_after_trial
from 
    ft_only;

--Q6: What is the number and percentage of customer plans after their initial free trial?
with first_two_plans as (
    select 
        *
    from
        cs3_foodie_fi.subscriptions
    qualify 
        row_number() over (partition by customer_id order by customer_id asc) = 2
    order by    
        customer_id asc
),

more_than_free_trial as (
    select
        *
    from
        first_two_plans
    where
        plan_id != 4
)

select
    t2.plan_name,
    count(distinct customer_id) as num_customers,
    round( (count(distinct customer_id)) / (select count(distinct customer_id) from cs3_foodie_fi.subscriptions), 2) as pct_of_customers
from
    more_than_free_trial t1
join
    cs3_foodie_fi.plans t2 on t1.plan_id = t2.plan_id
group by
    t2.plan_name;

-- 7. What is the customer count and percentage breakdown of all 5 plan_name values at 2020-12-31?
    
with last_day_of_year as (
    select
        *
    from 
        cs3_foodie_fi.subscriptions
    where
        start_date = '2020-12-31'
)

select
    t2.plan_name,
    count(distinct customer_id) num_customers,
    round( (count(distinct customer_id) / (select count(distinct customer_id) from cs3_foodie_fi.subscriptions)), 2 ) pct_customers
from 
    last_day_of_year t1
right join
    cs3_foodie_fi.plans t2 on t1.plan_id = t2.plan_id
group by
    t2.plan_name;

-- 8. How may customers have upgraded to an annual plan in 2020

select
    count(distinct customer_id) num_customers
from 
    cs3_foodie_fi.subscriptions
where
    plan_id = 3 and year(start_date) = 2020; 

-- 9. How many days on average does it take for a customer to an annual plan from the day they join Foodie-Fi?

with only_on_annual_plan as(
    select
        *
    from 
        cs3_foodie_fi.subscriptions
    where
        plan_id = 3
)

select
    round(avg(t2.start_date - t1.start_date)) avg_to_annual
from 
    (select * from cs3_foodie_fi.subscriptions where plan_id = 0) t1
join
    only_on_annual_plan t2 on t1.customer_id = t2.customer_id;

-- 10. Can you further breakdown this average value into 30 day periods (i.e. 0-30 days, 31-60 days etc)

with only_on_annual_plan as(
    select
        *
    from 
        cs3_foodie_fi.subscriptions
    where
        plan_id = 3
)

select
    t1.customer_id,
    case
        when (t2.start_date - t1.start_date) <= 30 then '0-30 days'
        when (t2.start_date - t1.start_date) > 30 and (t2.start_date - t1.start_date) <= 60 then '31 - 60 days'
        else 'greater than 60 days'
        end as upgrade_windows
from 
    (select * from cs3_foodie_fi.subscriptions where plan_id = 0) t1
join
    only_on_annual_plan t2 on t1.customer_id = t2.customer_id;

-- 11. How many customers downgraded from a pro monthly to a basic monthly plan in 2020?

with basic_monthly as (
    select
        *
    from 
        cs3_foodie_fi.subscriptions
    where
        plan_id = 1 and year(start_date) = 2020
),

pro_monthly as (
    select
        *
    from 
        cs3_foodie_fi.subscriptions
    where
        plan_id = 2 and year(start_date) = 2020
)

select
    *
from 
    basic_monthly t1
join 
    pro_monthly t2 
on
    t1.customer_id = t2.customer_id and t2.start_date < t1.start_date
