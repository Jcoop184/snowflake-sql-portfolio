# 2023: Week 2 - International Bank Account Numbers

**Challenge Link:** [Preppin' Data 2023 Week 2](https://preppindata.blogspot.com/2023/01/2023-week-2-international-bank-account.html)  
**Created by:** Jenny Martin  

## Overview
Data Source Bank has a requirement to construct International Bank Account Numbers (IBANs), even for transactions taking place in the UK. All the necessary information is in separate fields and needs to be joined and concatenated in the correct order.

## Inputs
* A list of the transactions, with information about the receiving bank account.

<img width="581" height="280" alt="Screenshot 2026-12-22 161946" src="https://github.com/user-attachments/assets/a217d261-d00f-4c1a-9ca1-c66b9a551b67" />

* A lookup table for the SWIFT Bank Codes.

<img width="597" height="324" alt="Screenshot 2026-12-22 161955" src="https://github.com/user-attachments/assets/cdb07fa9-7cf9-4588-9e24-5220343227ae" />


## Requirements
1. Input the data.
2. In the Transactions table, there is a `Sort Code` field which contains dashes. Remove these so we just have a 6-digit string.
3. Use the SWIFT Bank Code lookup table to bring in additional information about the SWIFT code and Check Digits of the receiving bank account.
4. Add a field for the Country Code.
   * *Hint: All these transactions take place in the UK so the Country Code should be `GB`.*
5. Create the `IBAN` by combining the fields in the required order.
   * *Hint: Watch out for trying to combine string fields with numeric fields — check data types.*
6. Remove unnecessary fields.
7. Output the data.

## Output

<img width="453" height="418" alt="Screenshot 2026-12-22 162006" src="https://github.com/user-attachments/assets/eb594939-59b6-4013-8ad8-24c60b30a080" />


* **Rows:** 100 rows (101 including headers)
* **Fields (2):**
  * `Transaction ID`
  * `IBAN`
