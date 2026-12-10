# Week 8 - Taking Stock

## Input

There are 12 files to input this week. Each number in the file name reflects the month it came from (January's file doesn't have a value)



<img width="1141" height="284" alt="Screenshot 2026-12-10 163812" src="https://github.com/user-attachments/assets/76f94684-6247-41d7-b110-5363efa8662f" />


Requirements:
- Input each of the 12 monthly files
- Create a 'file date' using the month found in the file name
- The Null value should be replaced as 1
- Clean the Market Cap value to ensure it is the true value as 'Market Capitalisation'
- Remove any rows with 'n/a'
- Categorise the Purchase Price into groupings
    - 0 to 24,999.99 as 'Low'
    - 25,000 to 49,999.99 as 'Medium'
    - 50,000 to 74,999.99 as 'High'
    - 75,000 to 100,000 as 'Very High'
- Categorise the Market Cap into groupings
    - Below $100M as 'Small'
    - Between $100M and below $1B as 'Medium'
    - Between $1B and below $100B as 'Large' 
    - $100B and above as 'Huge'
- Rank the highest 5 purchases per combination of: file date, Purchase Price Categorisation and Market Capitalisation Categorisation.
- Output only records with a rank of 1 to 5

## Output

<img width="1136" height="267" alt="Screenshot 2026-12-10 164010" src="https://github.com/user-attachments/assets/1f2d478d-c8f4-4945-8f13-56c605d68a1a" />

10 data fields:

- Market Capitalisation Categorisation
- Purchase Price Categorisation
- File Date
- Ticker
- Sector
- Market
- Stock Name
- Market Capitalisation
- Purchase Price
- Rank
  
831 rows (832 rows incl. headers)

Link to Webpage: https://preppindata.blogspot.com/2023/02/2023-week-8-taking-stock.html
