# JJ Larsen SQL Final Project
This is my Structured Query Language final project analyzing a chocolate sales data set from 2023 using SQLITE
# Chocolate Sales Analysis SQL Final Project

## Project Overview

For my SQL final project I chose a chocolate sales dataset covering 2023 and 2024. The dataset contains information about products, customers, stores, and sales transactions. I wanted to explore which products generate the most revenue, which countries are the most profitable, and whether customer loyalty affects spending. I used SQLite and DBeaver to organize the data into 5 tables from the 5 csv provided from Kaggle and analyze it using SQL queries.

## Database Structure

The database contains five tables:

- **sales:** Contains transaction information such as order dates, quantities, revenue, costs, and profit.
- **products:** Contains product names, brands, categories, cocoa percentages, and weights.
- **customers:** Contains customer information such as age, gender, and most importantly for my questions loyalty membership.
- **stores:** Contains store names, locations, and store types.
- **calendar:** Contains date, month, year, day, week, and day of week.

The sales table connects to the other four tables through their corresponding ID or date columns.

## Data Cleaning

Before diving in I checked the dataset for missing or duplicate ids and sales records that didn't match the other tables. there were 9,764 sales transactions referencing two product ids that were missing from the products table they were P0000 and P0201. So I removed these transactions to keep the product relationships consistent and work easier for myself.

## SQL Analysis

### Q1 which products generate the most revenue?

The top-selling products generated relatively similar amounts of revenue with several products earning around $129,000–$132,000 but #1 pulling through by just $15 was dark chocolate with 60% cocoa!

### Q2 which countries generate the most profit?

Canada generated the most profit at $2,013,945.16 followed by the UK at $1,911,788.83 and ouch Germany generated the least profit with $1,212,037.62.

One interesting finding was how close the USA and France were with only about a $1,047 difference in total profit. Canada also stood out by being the only one to make over $2 million. The results also showed that multiple chocolate varieties, including milk, white, dark, truffle, and praline chocolate, showed up in the final results meaning theres not just one dominant flavor.

###  Q3 who spends more money loyalty or non loyalty memebers?

I had a hunch that non loyalty members would spend more and as luck would have it the results proved that was the case! Nonmembers spent an average of $25.52 per transaction while loyalty members spent $25.45. (many of the numbers/conclusions are small in this dataset) and in this case using python to find the correl we get Correlation: -0.0022! which is incredible small an non significant. However this doesn't tell us whether loyalty members purchase more frequently or spend more overall.

### Q4 which chocolate categories sell the most units?

Praline chocolate sold the most units at 784,435, followed by white chocolate at 714,967 and dark chocolate at 623,247.

One unexpected thing was that milk chocolate sold the fewest at 385,619. I would have thought milk chocolate would have been one of the most popular flavors but nevertheless the results showed otherwise.

###  Q5 (the big one) what products generate above and beyond results?

For this query, I wanted to identify which items generated more revenue than the average product. I used a subquery to calculate the average product revenue and then used a having filter to filter out products that were below that average. The query returned 91 out of 200 products with above average results! Dark Chocolate 60% generated the most revenue at $131,813.61, followed by Truffle Chocolate 80% at $131,799.85. An excellent learning moment came from this query where I noticed that several products shared the same name which showed me why using product IDs is highly important when grouping data.

### Q6 (bonus question) do chocolate lovers aka loyalty members buy more chocolate on the weekends?

Sunday had the highest number of chocolate units sold to loyalty members at 214,595 which means they do indeed to their stocking up on the weekends!

<img width="1089" height="590" alt="image" src="https://github.com/user-attachments/assets/737a9e64-c507-4e86-86c5-3e3a68ec4543" />

And as part of this bonus question I exported the results and imported them into Python. I made a bar chart showing the total chocolate units purchased by loyalty members on each day of the week. Because the totals were so similar I adjusted the minimum value of the y axis to make the differences much easier to see.

## Key Takeaways

Overall I found some interesting trends in the chocolate sales dataset. Canada generated the most profit while praline chocolate sold the most units. I was correct when guessing that non loyalty members  would spend slightly more per transaction than loyalty members. I also discovered that loyalty members purchased the most chocolate on Sundays although sales were fairly consistent throughout the week.

# What I Learned

This project helped me practice using SQL to analyze a large dataset and understand how relational databases connect information across multiple tables. I gained more experience with join operations, filtering, agg functions, group by, and subqueries. One of the biggest things I think I learned was the importance of checking data quality before beginning an analysis especially when working with multiple tables that share related IDs. One of my favorite parts of the project was tagging on some python use to visualize and help with some other functions. It was fun to combine what I've learned so far to prepare myself for the future.
