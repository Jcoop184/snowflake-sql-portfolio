# 2023: Week 7 - Flagging Fraudulent Suspicions


As in many organisations, sometimes the answer to a question can only be found by combining multiple datasets together. Data Source Bank are looking to find transactions which may possibly be fraudulent. They define potentially fraudulent transactions as:

- Being more than £1,000 in value
- Excluding cancelled transactions
- Platinum Bank Accounts have different rules for identifying fraudulent transactions so we will exclude them from our analysis

  
What the fraud team need is the ability to make phone calls to customers to double check whether these transactions are genuine.

## Inputs
1. Transaction Path

   <img width="568" height="289" alt="Screenshot 2026-12-10 161158" src="https://github.com/user-attachments/assets/e8b08b40-64c8-4927-a963-b92ae35edab5" />

2. Transaction Detail

<img width="573" height="237" alt="Screenshot 2026-12-10 161206" src="https://github.com/user-attachments/assets/75b854f0-2070-44e8-a14f-604c87ab5468" />

3. Account Information

<img width="565" height="165" alt="Screenshot 2026-12-10 161212" src="https://github.com/user-attachments/assets/7cd3e033-ddb4-4a10-a818-eca0cedf88f9" />

4. Account Holders

<img width="723" height="150" alt="Screenshot 2026-12-10 165145" src="https://github.com/user-attachments/assets/29c8013c-8329-410d-8c74-e753ec52dd0c" />

### Requirements
- For the Transaction Path table:
  - Make sure field naming convention matches the other tables
- For the Account Information table:
  - Make sure there are no null values in the Account Holder ID
  - Ensure there is one row per Account Holder ID: Joint accounts will have 2 Account Holders, we want a row for each of them
- For the Account Holders table:
  - Make sure the phone numbers start with 07
- Bring the tables together
- Filter out cancelled transactions 
- Filter to transactions greater than £1,000 in value 
- Filter out Platinum accounts
Output the data

## Output

<img width="1126" height="142" alt="Screenshot 2026-12-10 165529" src="https://github.com/user-attachments/assets/753b98b4-2bd3-4c11-a415-09de6529052b" />

- 12 fields
  - Transaction ID
  - Account To
  - Transaction Date
  - Value
  - Account Number
  - Account Type
  - Balance Date
  - Balance
  - Name
  - Date of Birth
  - Contact Number
  - First Line of Address
- 476 rows (477 including headers)

Webpage Here: https://preppindata.blogspot.com/2023/02/2023-week-7-flagging-fraudulent.html 
