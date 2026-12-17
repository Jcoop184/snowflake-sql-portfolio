# Public Transit Data Pipeline: Snowflake to Tableau

An end-to-end data modeling and engineering project that transforms a 500,000-row public transportation dataset into an optimized star schema in Snowflake, designed for fast BI querying and published as tailored data sources in Tableau Server.

Read the Full Blog Here: https://www.thedataschool.com/jalil-cooper/data-structures-2-advanced-data-modeling/
## 📌 Project Overview

This project walks through the full data pipeline workflow:
1. **Data Sourcing:** Acquired a 500,000-row, 31-column Public Transportation Usage dataset from Kaggle covering 6–16 transit routes across 6 global cities (measured hourly).
2. **Schema Design:** Modeled normalized fact and dimension tables to reduce redundancy, optimize query performance, and serve two distinct stakeholder personas.
3. **Data Warehousing (Snowflake):** Built and populated the tables using SQL DDL and DML commands.
4. **BI Integration (Tableau Server):** Connected Snowflake to Tableau, constructed the relational models, and published two role-specific data sources.

## 👥 Stakeholder User Stories

To ensure the data models remained focused and lightweight, two separate schemas were developed based on specific analytical needs:

* **MTA Operations Specialist:** Needs to evaluate rail efficiency to increase choice ridership by tracking cancellation frequency and comparing scheduled vs. actual arrival times.
* **London Urban Policy Expert:** Needs to allocate transit budgets effectively by analyzing passenger demand (boarding/alighting counts and occupancy rates) across specific routes and transit modes.

## 🗂️ Schema & Engineering Highlights

* **Surrogate Keys for Performance:** Replaced repeating string attributes (e.g., `service_status`) in the 500,000-row fact table with integer-based lookup keys to accelerate parsing and query execution in Tableau.
* **Primary Key Constraints:** Defined explicit primary keys across dimension tables during table creation.

### Example: Dimension Table (DDL & DML)
```sql
CREATE OR REPLACE TABLE JC_Route_Type_Dim (
    route_id VARCHAR(50) PRIMARY KEY,
    route_type VARCHAR(50),
    vehicle_capacity INT,
    is_electric BOOLEAN,
    operates_at_night BOOLEAN
);

INSERT INTO JC_Route_Type_Dim (
    route_id,
    route_type,
    vehicle_capacity,
    is_electric,
    operates_at_night
)
SELECT
    route_id,
    route_type,
    vehicle_capacity,
    IFF(is_electric = 1, TRUE, FALSE) AS is_electric,
    IFF(operates_night = 1, TRUE, FALSE) AS operates_at_night
FROM JC_RAW_DATA
WHERE trip_id IS NOT NULL
GROUP BY ALL;
