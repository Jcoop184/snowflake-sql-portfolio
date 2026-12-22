# 2023: Week 5 - DSB Ranking

**Challenge Link:** [Preppin' Data 2023 Week 5](https://preppindata.blogspot.com/2023/02/2023-week-5-dsb-ranking.html)  
**Created by:** Carl Allchin  

## Overview
Building on the aggregation technique from Week 1, this intermediate challenge looks at two analytical calculations — **Ranking** and **Level of Detail (LOD) calculations** — to add directly to the dataset before sharing it with end users.

## Inputs

<img width="1139" height="404" alt="Screenshot 2026-12-22 160757" src="https://github.com/user-attachments/assets/543d3608-8bcd-4897-b3fb-2234af0e694c" />


## Requirements
1. Input the data.
2. Create the bank code by splitting off the letters from the `Transaction Code` and call this field `Bank`.
3. Change `Transaction Date` to just be the month of the transaction.
4. Total up the transaction values so you have one row for each bank and month combination.
5. Rank each bank for their value of transactions each month against the other banks (`1st` is the highest value of transactions, `3rd` the lowest).
6. Without losing all of the other data fields, find:
   * The average rank a bank has across all of the months — call this field `Avg Rank per Bank`.
   * The average transaction value per rank — call this field `Avg Transaction Value per Rank`.
7. Output the data.

## Output

<img width="1123" height="318" alt="Screenshot 2026-12-22 160950" src="https://github.com/user-attachments/assets/950ff442-4600-4712-9f65-965761e83eec" />


* **Rows:** 36 rows (37 rows including headers)
* **Fields (6):**
  * `Transaction Date`
  * `Bank`
  * `Value`
  * `Bank Rank per Month`
  * `Avg Transaction Value per Rank`
  * `Avg Rank per Bank`
