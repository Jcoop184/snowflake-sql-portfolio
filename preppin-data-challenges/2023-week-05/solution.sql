with rank_per_month as (
select 
    month(to_date(transaction_date, 'DD/MM/YYYY HH24:MI:SS')) month_int,
    regexp_substr(transaction_code, '[A-Z]+') Bank,
    sum(value) as value,
    rank() over (partition by month_int order by sum(value) desc) Bank_Rank_Per_Month
from 
    pd2023_wk01
group by
    month(to_date(transaction_date, 'DD/MM/YYYY HH24:MI:SS')), Bank
order by
    month_int asc
),

avg_transaction_value as (
select
    Bank_Rank_Per_Month,
    avg(value) avg_transaction_value_per_rank
from 
    rank_per_month
group by 
    all
),

avg_bank_per_rank as (
select
    Bank,
    avg(Bank_Rank_Per_Month) avg_rank_per_bank
from 
    rank_per_month
group by 
    Bank
)

select
    t1.*,
    t2.avg_transaction_value_per_rank,
    t3.avg_rank_per_bank
from 
    rank_per_month t1
join 
    avg_transaction_value t2 on t1.Bank_Rank_Per_Month = t2.Bank_Rank_Per_Month
join 
    avg_bank_per_rank t3 on t1.Bank = t3.Bank;
