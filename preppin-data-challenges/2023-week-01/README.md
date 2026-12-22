# 2023: Week 1 - The Data Source Bank

**Challenge Link:** [Preppin' Data 2023 Week 1](https://preppindata.blogspot.com/2023/01/2023-week-1-data-source-bank.html)  
**Created by:** Carl Allchin  

## Overview
The subject for January is our new (fake) bank — The Data Source Bank (DSB). This week we have had a report with a number of transactions that have not just our transactions, but other banks' too. The goal is to clean up the data and produce three aggregated outputs.

## Inputs

<img width="1139" height="404" alt="Screenshot 2026-12-22 160757" src="https://github.com/user-attachments/assets/a5ca4eb3-bcb5-46c8-8ae5-70a8ae7ed730" />


## Requirements
1. Input the data.
2. Split the `Transaction Code` to extract the letters at the start of the transaction code. These identify the bank that processes the transaction.
   * Rename the new field with the Bank code to `Bank`.
3. Rename the values in the `Online or In-person` field: `Online` for the `1` values and `In-Person` for the `2` values.
4. Change the date to be the day of the week.
5. Different levels of detail are required in the outputs. Sum up the values of the transactions in three ways:
   * Total Values of Transactions by each bank
   * Total Values by Bank, Day of the Week, and Type of Transaction (Online or In-Person)
   * Total Values by Bank and Customer Code
6. Output each data file.

## Outputs

### Output 1: Total Values of Transactions by each bank

<img width="742" height="313" alt="Screenshot 2026-12-22 162543" src="https://github.com/user-attachments/assets/09e9fd9f-e0d5-4270-81eb-704616f14bfd" />

* **Rows:** 3 rows of data (4 including headers)
* **Fields (2):**
  * `Bank`
  * `Value`

### Output 2: Total Values by Bank, Day of the Week and Type of Transaction

<img width="1124" height="493" alt="Screenshot 2026-12-22 162554" src="https://github.com/user-attachments/assets/9104cd1a-22c0-47ec-8fb8-30865cd8806f" />

* **Rows:** 42 rows of data (43 including headers)
* **Fields (4):**
  * `Bank`
  * `Online or In-Person`
  * `Transaction Date`
  * `Value`

### Output 3: Total Values by Bank and Customer Code

<img width="566" height="351" alt="Screenshot 2026-12-22 162606" src="https://github.com/user-attachments/assets/598c47e0-5d20-4509-9579-620ea1c0d134" />

* **Rows:** 33 rows of data (34 including headers)
* **Fields (3):**
  * `Bank`
  * `Customer Code`
  * `Value`
