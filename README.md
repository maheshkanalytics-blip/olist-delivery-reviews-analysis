# olist-delivery-reviews-analysis
SQL, Excel, Power Bi analysis of delivery days and review scores 

I analyzed the Olist Brazilian e-commerce dataset to see how late deliveries affect customer reviews. Late orders averaged 2.57 stars, while on-time orders averaged 4.29.

![Dashboard](olist_dashboard.png)

## Tools used 

 - I used SQL for profile , clean and analyse the data 
 - I used Excel to verify my SQL results with formulas and pivot tables 
 - I used Power bi to build the dashboard of the key results 

## Business Questions 

1. What percent of delivered orders arrived after the estimated delivery date ?
2. What is the average number of days from purchase to delivery ?
3. Which month has the highest percent of late orders ?
4. Which month has the highest percent of early orders ?
5. What percent of orders get a reviwe ?
6. What percent of reviews are 5 stars ?
7. What percent of reviews are 1 stars ?
8. Do late orders get worse review scores ?

## Key Findings 

- Late orders are 8.11% that is 7826 out of 96470 delivered orders.
- The average delivery time is 12.50 days from purchase to delivery for delivered orders.
- The highest late percent is in March 2018 , 21.36% that is 1496 out of 7003 orders. Months in under 100 orders are left out.
- Most months have over 90% early orders. October 2016 is highest at 98.87% , then june 2018 at 98.645.
- 99.33% of delivred orders got a review . that is 95824 out of 96470 . Only 646 orders have no review.
- 57.77% of reviews are 5 stars that is 57001 out of 98673 reviews.
- 11.52% reviews are one stars that is 11366 out of 98673 reviews.
- Late orders get much worse reviews. On time orders average is 4.29 stars , late orders average 2.57 stars and about 1.7 stars lower.

## Data cleaning decisions

- kept only delivered orders ,96478 beacuse cancelled and shipped orders never arrived.
- Excluded 8 delivered orders with no delivery date , because the late and early can't be calculated . 96470 orders.
- Ignored carrier date erros (166 , 23 and 1359 orders), beacuse no question uses the carrier date.
- Ignored 14 delivered orders with no approved date and 2 with no carrier date , because no question uses these columns.
- Left out months with fewer then 100 orders , because their percent are misleading and months use the purchase date.
- kept latest review for each order , 98673 reviews , and 551 older repeats were left out.
- Cleaned only the orders and reviews , because the questions use only those. Other tables are not cleaned for now.
- Kept 298 orders that took over 60 days , because they are real slow deliveries.

## Excel File 
The Excel file is in google drive , Because the file size is too big , and in the file there are pivot tables that check SQL results.
https://docs.google.com/spreadsheets/d/1R10uBhol4gEKsfmg99TIes8_wBbxNjuM/edit?usp=sharing&ouid=117886383931661300407&rtpof=true&sd=true

![Excel Pivot](excel_pivot.png)
