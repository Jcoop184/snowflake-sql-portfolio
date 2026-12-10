# Week 11 - Which customers are closest?
Data Source Bank want some quick and dirty analysis. They know where their customers are, they know where their branches are. But they don't know which customers are closest to which branches. Which customers should they be prioritising based on proximity to their branches?

There are 2 steps we'll need to use:

1. Transform the latitude and longitudes from decimal degrees to radians by dividing them by 180/pi
2. The distance (in miles) can then be calculated as:  3963 * acos((sin(lat1) * sin(lat2)) + cos(lat1) * cos(lat2) * cos(long2 – long1)) 


## Inputs
We have 2 inputs for our analysis:

### Customer Locations 

<img width="581" height="345" alt="Screenshot 2026-12-10 155559" src="https://github.com/user-attachments/assets/36636b63-1c65-4b55-9af7-508af3835000" />

### DSB Branches 

<img width="579" height="245" alt="Screenshot 2026-12-10 155605" src="https://github.com/user-attachments/assets/c3fec078-66ea-4f8e-bb10-5bd4fe67d919" />


Requirements:
- Append the Branch information to the Customer information
- Transform the latitude and longitude into radians
- Find the closest Branch for each Customer
- Make sure Distance is rounded to 2 decimal places
- For each Branch, assign a Customer Priority rating, the closest customer having a rating of 1

## Output

<img width="707" height="203" alt="Screenshot 2026-12-10 155610" src="https://github.com/user-attachments/assets/5ddc70cf-00ca-4d01-a48d-b31120954989" />

- 8 fields
- Branch
- Branch Long
- Branch Lat
- Distance
- Customer Priority
- Customer
- Address Long
- Address Lat
125 rows (126 including headers)

Link to Original Webpage: https://preppindata.blogspot.com/2023/03/2023-week-11-which-customers-are-closest.html
