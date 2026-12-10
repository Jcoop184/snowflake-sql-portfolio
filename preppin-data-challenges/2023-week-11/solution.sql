with customer_locs_clean as (

select
    customer,
    address_lat / (180/pi()) as address_lat_rad,
    address_long / (180/pi()) as address_long_rad
from 
    pd2023_wk11_dsb_customer_locations

),

dsb_branches_clean as (

select
    branch,
    branch_lat / (180/pi()) as branch_lat_rad,
    branch_long / (180/pi()) as branch_long_rad
from 
    pd2023_wk11_dsb_branches
)

select
    branch,
    branch_long_rad,
    branch_lat_rad,
    round( 3963 * acos((sin(branch_lat_rad) * sin(address_lat_rad)) + cos(branch_lat_rad) * cos(address_lat_rad) * cos(address_long_rad - branch_long_rad)), 2) as distance,
    row_number() over (partition by branch order by distance asc, branch asc) as customer_priority,
    customer,
    address_long_rad,
    address_lat_rad
from 
    customer_locs_clean
cross join 
    dsb_branches_clean
order by 
     branch asc, distance asc;
