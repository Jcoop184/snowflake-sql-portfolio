with incoming_txns as (
select
    t3.account_number,
    t2.transaction_date,
    t2.value,
    t3.balance_date,
    t3.balance
from 
    pd2023_wk07_transaction_path t1
join
    pd2023_wk07_transaction_detail t2 on t1.transaction_id = t2.transaction_id
join 
    pd2023_wk07_account_information t3 on t1.account_to = t3.account_number
where
    t2.cancelled_ = 'N'
),

outgoing_txns as (
select
    t3.account_number,
    t2.transaction_date,
    - t2.value,
    t3.balance_date,
    t3.balance
from 
    pd2023_wk07_transaction_path t1
join
    pd2023_wk07_transaction_detail t2 on t1.transaction_id = t2.transaction_id
join 
    pd2023_wk07_account_information t3 on t1.account_from = t3.account_number
where
    t2.cancelled_ = 'N'
),

unioned_tables as (

select * from incoming_txns
union all 
select * from outgoing_txns

),

final as (

select
    account_number,
    balance_date,
    null as value,
    balance
from 
    pd2023_wk07_account_information

union all

select
    account_number,
    transaction_date as balance_date,
    value,
    sum(value) over (partition by account_number order by transaction_date asc, value desc) + balance as running_balance
from 
    unioned_tables
order by
    account_number asc, balance_date asc, value desc

)

select * from final;
