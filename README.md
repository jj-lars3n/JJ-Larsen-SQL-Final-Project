# JJ-Larsen-SQL-Final-Project
This is me Structured Query Language final project analyzing a chocolate sales data set from 2023 using SQLITE
# Chocolate Sales Analysis — SQL Final Project

## Project Overview

For my SQL final project, I chose a chocolate sales dataset covering 2023 and 2024. The dataset contains information about chocolate products, customers, stores, and sales transactions. I wanted to explore which products generate the most revenue, which countries are the most profitable, and whether customer loyalty affects spending. I used SQLite and DBeaver to organize the data into five tables from the 5 csv provided from Kaggle and analyze it using SQL queries.

## Database Structure

The database contains five tables:

- **sales:** Contains transaction information such as order dates, quantities, revenue, costs, and profit.
- **products:** Contains product names, brands, categories, cocoa percentages, and weights.
- **customers:** Contains customer information such as age, gender, and loyalty membership.
- **stores:** Contains store names, locations, and store types.
- **calendar:** Contains date information, including years, months, and days.

The sales table connects to the other four tables through their corresponding ID or date columns.

## Data Cleaning

Before starting my analysis, I checked the dataset for missing ID values, duplicate IDs, and sales records that didn't match the other tables.

I found 9,764 sales transactions referencing two product IDs that were missing from the products table: P0000 and P0201.

I removed these transactions to keep the product relationships consistent. This reduced the sales table from 1,000,000 records to 990,236 records.

Removing these transactions also means their revenue and profit are excluded from the analysis.

## SQL Analysis

### Query 1: Which Chocolate Products Generate the Most Revenue?

**Purpose:**

I wanted to find out which chocolate products generated the most revenue. I used an INNER JOIN to connect the sales and products tables, then used SUM to calculate the total revenue for each product.

**Findings:**

The top-selling products generated relatively similar amounts of revenue, with several products earning around $129,000–$132,000.

The results also showed that multiple chocolate varieties, including milk, white, dark, truffle, and praline chocolate, appeared among the highest-revenue products.

This suggests that revenue is spread across several chocolate varieties rather than being concentrated in just one type.

*Note: The highest-revenue product still needs to be confirmed from the first row of the query results.*
