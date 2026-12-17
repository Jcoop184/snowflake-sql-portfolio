-- creating service status id for dimension table as a subquery and to replace the string in the fact table
select
    service_status
    , dense_rank() over (order by service_status) as ss_id
from 
    JC_RAW_DATA
group by
    service_status;

-- creating fare type id for dimension table as a subquery and to replace the string in the fact table
select
    fare_type
    , row_number() over (order by fare_type) as fare_type_id
from 
    JC_RAW_DATA
group by
    fare_type;
    
-- creating weather_condition_id for dimension table as a subquery and to replace the string in the fact table
select
    weather_condition
    , row_number() over (order by weather_condition) as wc_id
from 
    JC_RAW_DATA
group by
    weather_condition;
    
-- creating anomaly_type_id for dimension table as a subquery and to replace the string in the fact table
select
    anomaly_type
    , row_number() over (order by anomaly_type) as at_id
from 
    JC_RAW_DATA
group by
    anomaly_type;

-- sanitcy check fact table
select
    trip_id
    , to_date(split_part(timestamp::varchar, ' ', 1), 'MM/DD/YYYY')  as timestamp_date
    , to_time(split_part(timestamp::varchar, ' ', 2)) as timestamp_hour
    , route_id
    , dense_rank() over (order by city) as city_id
    , boarding_count
    , alighting_count
    , passenger_count
    , round( occupancy_rate, 2) as occupancy_pct
    , delay_minutes
    , actual_travel_min
    , dense_rank() over (order by service_status) as ss_id
    , dense_rank() over (order by fare_type) as fare_type_id
    , temperature_c
    , dense_rank() over (order by weather_condition) as weather_condition_id
    , anomaly_flag
    , dense_rank() over (order by anomaly_type) as anomaly_type_id
from
    JC_RAW_DATA
order by
    passenger_count desc;

--timestamp day table 
select
    to_date(timestamp, 'MM/DD/YYYY HH:MI') as timestamp_day
from
    JC_RAW_DATA
group by
    timestamp_day;

-- city id table 

select
    city,
    dense_rank() over (order by city) as city_id
from
    JC_RAW_DATA
group by
    city;
-- Fact Table

create or replace table JC_Public_Transit_Fact (
    trip_id varchar(50)
    , timestamp_date date
    , timestamp_time time
    , route_id varchar(50)
    , city_id varchar(20)
    , boarding_count int
    , alighting_count int
    , passenger_count int
    , occupancy_rate float
    , delay_minutes int
    , actual_travel_min float
    , service_status_id int
    , fare_type_id int
    , weather_condition_id int
    , temperature_c float
    , anomaly_flag int
    , anomaly_type_id int
);
insert into JC_Public_Transit_Fact (
    trip_id
    , timestamp_date
    , timestamp_time
    , route_id
    , city_id
    , boarding_count 
    , alighting_count 
    , passenger_count 
    , occupancy_rate 
    , delay_minutes
    , actual_travel_min 
    , service_status_id 
    , fare_type_id 
    , weather_condition_id 
    , temperature_c 
    , anomaly_flag 
    , anomaly_type_id 
)
select
     trip_id
    , to_date(split_part(timestamp::varchar, ' ', 1), 'YYYY-MM-DD')  as timestamp_date
    , to_time(split_part(timestamp::varchar, ' ', 2)) as timestamp_hour
    , route_id
    , dense_rank() over (order by city) as city_id
    , boarding_count
    , alighting_count
    , passenger_count
    , round( occupancy_rate, 2) as occupancy_pct
    , delay_minutes
    , actual_travel_min
    , dense_rank() over (order by service_status) as ss_id
    , dense_rank() over (order by fare_type) as fare_type_id
    , temperature_c
    , dense_rank() over (order by weather_condition) as weather_condition_id
    , anomaly_flag
    , dense_rank() over (order by anomaly_type) as anomaly_type_id
from
    JC_RAW_DATA
where
    trip_id is NOT null;
 
-- City Dimension table, had to drop and remake due to syntax error

create or replace table JC_City_Dim(
    city_id int PRIMARY KEY
    , city varchar(20)
);

insert into JC_City_Dim (
    city_id
    , city
)

select
    dense_rank() over (order by city) as city_id
    , city
from
    JC_RAW_DATA
group by
    city;
    
-- service status dimension table

create or replace table JC_Service_Status_Dim(
    service_status_id int PRIMARY KEY
    , service_status varchar(50)
);

insert into JC_Service_Status_Dim(
    service_status_id 
    , service_status
)

select
    dense_rank() over (order by service_status) as service_status_id
    , service_status
from 
    JC_RAW_DATA
group by
    service_status;

-- fare type dimension table
create or replace table JC_Fare_Type_Dim(
    fare_type_id int
    , fare_type varchar(50)
);

insert into JC_Fare_Type_Dim(
    fare_type_id
    , fare_type
)

select
    dense_rank() over (order by fare_type) as fare_type_id
    , fare_type
from 
    JC_RAW_DATA
group by
    fare_type;

-- Route Details Dimension Table

create or replace table JC_Route_Details_Dim(
    route_id varchar(50) PRIMARY KEY
    , origin_station varchar(50)
    , destination_station varchar(50)
    , route_length_km float
    , scheduled_travel_min int
    , headway_min int
);

insert into JC_Route_Details_Dim (
    route_id
    , origin_station
    , destination_station
    , route_length_km
    , scheduled_travel_min
    , headway_min
)

select
    route_id
    , origin_station
    , dest_station
    , route_length_km::float
    , scheduled_travel_min
    , headway_min
from
    JC_RAW_DATA
group by
    all;

-- route type dimension table


create or replace table JC_Route_Type_Dim(
    route_id varchar(50) PRIMARY KEY
    , route_type varchar(50)
    , vehicle_capacity int
    , is_electric boolean
    , operates_at_night boolean
);

insert into JC_Route_Type_Dim(
    route_id
    , route_type
    , vehicle_capacity
    , is_electric
    , operates_at_night
)

select
   route_id
   , route_type
   , vehicle_capacity
   , IFF(is_electric = 1, TRUE, FALSE) as is_electric
   , IFF(operates_night = 1, TRUE, FALSE) as operates_at_night
from 
    JC_RAW_DATA
where
    trip_id is not NULL
group by
    all;

-- Daily Demand Dimension Table

create or replace table JC_Daily_Demand_Dim (
    timestamp_date date PRIMARY KEY
    , is_weekend boolean
    , is_holiday boolean
);

insert into JC_DAILY_DEMAND_DIM (
    timestamp_date
    , is_weekend
    , is_holiday
)

select
    to_date(split_part(timestamp::varchar, ' ', 1), 'MM/DD/YYYY')  as timestamp_date
    , IFF(is_weekend = 1, TRUE, false) as is_weekend
    , iff(is_holiday = 1, TRUE, false) as is_holiday
from 
    JC_RAW_DATA
group by
    all;

-- Hourly Demand Table

create or replace table JC_Hourly_Demand_Dim(
    timestamp_hour time PRIMARY KEY
    , city_id int
    , is_school_hour boolean
    , is_peak_hour boolean
    , is_night_service boolean
);

insert into JC_HOURLY_DEMAND_DIM(
    timestamp_hour
    , city_id
    , is_school_hour
    , is_peak_hour
    , is_night_service
)

select
     to_time(split_part(timestamp::varchar, ' ', 2)) as timestamp_hour
    , dense_rank() over (order by city) as city_id
    , IFF(is_school_hours = 1, true, false) as is_school_hour
    , IFF(is_peak_hour = 1, true, false) as is_peak_hour
    , iff(is_night_service = 1, true, false) as is_night_service
from
    jc_raw_data
group by
    city
    , timestamp_hour
    , is_school_hour
    , is_peak_hour
    , is_night_service;

-- Weather_Conditions_ID_Dim

create or replace table JC_Weather_Conditions_Dim(
    weather_conditions_id int PRIMARY KEY
    , weather_condition varchar(50)
);

insert into JC_Weather_Conditions_Dim(
    weather_conditions_id
    , weather_condition
)

select
    dense_rank() over (order by weather_condition) as weather_conditions_id
    , weather_condition
from
    JC_RAW_DATA
group by
    weather_condition;

-- Anomaly Dimension Table

create or replace table JC_Anomaly_Code_Dim(
    anomaly_type_id int PRIMARY KEY
    , anomaly_type varchar(50)
);

insert into JC_Anomaly_Code_Dim(
    anomaly_type_id
    , anomaly_type
)

select
    dense_rank() over (order by anomaly_type) as anomaly_type_id
    , anomaly_type
from 
    JC_RAW_DATA
group by
    anomaly_type;

select
    *
from
    JC_ANOMALY_CODE_DIM;
