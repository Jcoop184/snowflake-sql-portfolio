# 2023: Week 4 - New Customers

**Challenge Link:** [Preppin' Data 2023 Week 4](https://preppindata.blogspot.com/2023/01/2023-week-4-new-customers.html)  
**Created by:** Jenny Martin  

## Overview
Data Source Bank acquires new customers every month, stored in separate tabs of an Excel workbook. To make comparisons between months easier, we need to consolidate all 12 months into one dataset and reshape the customer demographics from rows into columns.

## Inputs

<img width="565" height="403" alt="Screenshot 2026-12-22 161329" src="https://github.com/user-attachments/assets/81ad9009-64a1-46ec-a8c1-a8a9688201bd" />

## Requirements
1. Input the data.
2. Stack the tables on top of one another (union), since they have the same fields in each sheet.
3. Some of the fields aren't matching up due to differences in spelling — merge these fields together.
4. Make a `Joining Date` field based on the `Joining Day`, Table Names (month), and the year `2023`.
5. Reshape (pivot) the data so there is a field for each demographic, for each new customer.
6. Ensure all data types are correct for each field.
7. Remove duplicates.
   * If a customer appears multiple times, take their **earliest** joining date.
8. Output the data.

<img width="553" height="322" alt="Screenshot 2026-12-22 161341" src="https://github.com/user-attachments/assets/b5b46dac-c63f-4321-b891-d303a3451c8f" />


## Output
* **Rows:** 989 rows (990 including headers)
* **Fields (5):**
  * `ID`
  * `Joining Date`
  * `Account Type`
  * `Date of Birth`
  * `Ethnicity`
