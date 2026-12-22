select
    tr.transaction_id::varchar as Transaction_ID
    , (CONCAT('GB', s.check_digits::varchar) || s.swift_code || regexp_substr(tr.sort_code, '[0-9]+') || tr.account_number::varchar) as IBAN
from
    PD2023_WK02_TRANSACTIONS as tr
join
    PD2023_WK02_SWIFT_CODES as s 
on
    tr.bank = s.bank;
