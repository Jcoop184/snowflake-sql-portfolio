-- aggregating total per bank
select
    regexp_substr(transaction_code, '[A-Z]+') as Bank
    , sum(value) as Total_Per_Bank
from
  PD2023_WK01
group by
    Bank;
    

-- Total Per Bank by day of the week and transaction type
select
    regexp_substr(transaction_code, '[A-Z]+') as Bank
    , IFF(online_or_in_person = 1, 'Online', 'In-person') as Online_or_In_Person
    , dayname(to_date(transaction_date, 'DD/MM/YYYY HH24:MI:SS')) as Day_of_Week
    , sum(value) as Total_by_Bank
from
    pd2023_wk01
group by
    Bank
    , Online_or_In_Person
    , Day_of_Week;
    

-- Total Values by Bank and Customer Code
select
    regexp_substr(transaction_code, '[A-Z]+') as Bank
    , customer_code as Customer_Code
    , sum(value) as Total_Per_Bank_and_Customer
from
    pd2023_wk01
group by
    Bank
    , Customer_Code;
