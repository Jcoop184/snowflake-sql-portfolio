# 2023: Week 9 - Customer Bank Statements

## Inputs
 
### Transaction Path 


<img width="568" height="289" alt="Screenshot 2026-12-10 161158" src="https://github.com/user-attachments/assets/43248371-c1c8-4441-a1e5-3f5d37230729" />


### Transaction Detail 


<img width="573" height="237" alt="Screenshot 2026-12-10 161206" src="https://github.com/user-attachments/assets/9e35f7ec-c24c-435d-8196-af488b4ef3a4" />


### Account Information 


<img width="565" height="165" alt="Screenshot 2026-12-10 161212" src="https://github.com/user-attachments/assets/afb4a79e-a595-4982-a0cf-654cfea95fe2" />


Requirements

For the Transaction Path table:
- Make sure field naming convention matches the other tables
- Filter out the cancelled transactions
- Split the flow into incoming and outgoing transactions 
- Bring the data together with the Balance as of 31st Jan 
- Work out the order that transactions occur for each account. Where multiple transactions happen on the same day, assume the highest value transactions happen first
- Use a running sum to calculate the Balance for each account on each day (hint)
- The Transaction Value should be null for 31st Jan, as this is the starting balance

## Output


<img width="567" height="298" alt="Screenshot 2026-12-10 161526" src="https://github.com/user-attachments/assets/6ee2b0d0-846f-488b-858b-663d12097c0c" />


4 fields:
- Account Number
- Balance Date
- Balance
- Transaction Value
20,378 rows (20,379 including headers)

Link to Webpage: https://preppindata.blogspot.com/2023/03/2023-week-9-customer-bank-statements.html 
