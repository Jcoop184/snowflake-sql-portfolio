with raw_table as(
select * from pd2023_wk08_01
union all 
select * from pd2023_wk08_02
union all
select * from pd2023_wk08_03
union all
select * from pd2023_wk08_04
union all
select * from pd2023_wk08_05
union all
select * from pd2023_wk08_06
union all
select * from pd2023_wk08_07
union all
select * from pd2023_wk08_08
union all
select * from pd2023_wk08_09
union all 
select * from pd2023_wk08_10
union all
select * from pd2023_wk08_11
union all
select * from pd2023_wk08_12
),

market_cap_value_conversion as (
select
    case
        when market_cap like '%M' then left(split_part(market_cap, '$', 2), length(market_cap) - 2)::float * 1000000
        else left(split_part(market_cap, '$', 2), length(market_cap) - 2)::float * 1000000000
        end Market_Capitalisation,
    *
from 
    raw_table

),

categorization as (
select 
    *,
    case 
        when split_part(purchase_price, '$', 2) <= 24999 then 'Low'
        when split_part(purchase_price, '$', 2) <= 49999 then 'Medium'
        when split_part(purchase_price, '$', 2) <= 74999 then 'High'
        else 'Very High'
        end purchase_price_category,
    case 
        when Market_Capitalisation < 100000000 then 'Small'
        when Market_Capitalisation < 1000000000 then 'Medium'
        when Market_Capitalisation < 100000000000 then 'Large'
        else 'Huge'
        end market_capitalisation_categories
from 
    market_cap_value_conversion
where
    market_cap != 'n/a'
)

select
    market_capitalisation_categories,
    purchase_price_category,
    ticker,
    sector,
    market,
    stock_name,
    Market_Capitalisation,
    split_part(purchase_price, '$', 2) Purchase_Price,
    rank() over (partition by market_capitalisation_categories, purchase_price_category order by Purchase_Price desc) rnk
from 
    categorization
qualify rnk <= 5
