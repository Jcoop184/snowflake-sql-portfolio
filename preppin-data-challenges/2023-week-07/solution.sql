with clean_acct_info as (
select 
    t1.account_number,
    t1.account_type,
    t2.value acct_holder_id,
    t1.balance_date,
    t1.balance
from 
    pd2023_wk07_account_information t1,
lateral
    split_to_table(t1.account_holder_id, ',') t2
where 
    account_holder_id is not null
),

clean_acct_holders as (
select
    account_holder_id,
    name,
    date_of_birth,
    contact_number,
    first_line_of_address
from 
    pd2023_wk07_account_holders
)

select
    t1.transaction_id,
    t1.account_to,
    t2.transaction_date,
    t2.value,
    t3.account_number,
    t3.account_type,
    t3.balance_date,
    t3.balance,
    t4.*
from 
    pd2023_wk07_transaction_path t1
join 
    pd2023_wk07_transaction_detail t2 on t1.transaction_id = t2.transaction_id
join 
    clean_acct_info t3 on t1.account_from = t3.account_number
join 
    clean_acct_holders t4 on t3.acct_holder_id = t4.account_holder_id
where 
    t2.cancelled_ = 'N' and t2.value > 1000 and t3.account_type != 'Platinum'
order by
    t1.transaction_id;
