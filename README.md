🚴 Bike Share Analytics & Business Performance Report

Fiscal Years: 2021 & 2022
Tools Used: PostgreSQL, SQL, Power BI
Author: Data Analytics Team
Project Type: End-to-End Data Analysis & Business Intelligence

📌 Project Overview

This project presents a comprehensive analysis of a Bike Share program across fiscal years 2021 and 2022. The data was processed using SQL and visualized in Power BI to identify trends in ridership, revenue, seasonal demand, and customer behavior.

The workflow included merging datasets, calculating financial metrics, and building an interactive dashboard to support business decision-making.

The analysis demonstrates strong business growth and provides actionable recommendations to improve performance.

🎯 Business Problem

The company needed insights to:

Understand rider growth trends
Analyze revenue and profit performance
Identify peak usage times
Evaluate seasonal demand patterns
Improve customer retention
Support pricing and operational decisions
📊 Key Performance Metrics
Metric	2021	2022	Growth
Total Riders	1,243,103	2,049,576	+64.9%
Price per Ride	$3.99	$4.99	+25.1%
Total Revenue	$4.96M	$10.23M	+106.2%
Total Profit	$4.94M	$10.20M	+106.3%
Profit Margin	99.6%	99.7%	+0.1%

The business experienced significant growth in both ridership and revenue, indicating strong demand and successful pricing strategies.

🧰 Tools & Technologies
PostgreSQL — Data storage and querying
SQL — Data transformation and analysis
Power BI — Dashboard visualization
CSV Files — Data source
CTE (Common Table Expression) — Query structuring
UNION ALL — Dataset merging
LEFT JOIN — Data integration
🔄 Data Pipeline

CSV Files
→ PostgreSQL Database
→ SQL Data Transformation
→ Power BI Dashboard

Steps performed:

Loaded two datasets (2021 and 2022) into PostgreSQL
Combined datasets using UNION ALL
Joined cost data using LEFT JOIN
Calculated revenue and profit
Built interactive dashboard in Power BI

The analysis pipeline integrated multiple datasets and computed derived financial metrics for reporting and visualization.

🧮 Key SQL Logic
WITH cte AS (
    SELECT * FROM bike_share
    UNION ALL
    SELECT * FROM bike_share_2
)

SELECT 
    dteday,
    season,
    a.yr,
    weekday,
    hr,
    rider_type,
    riders,
    price,
    COGS,
    riders * price AS revenue,
    riders * price - COGS AS profit

FROM cte a
LEFT JOIN cost_table b 
ON a.yr = b.yr;

This query merges yearly datasets and calculates revenue and profit for each record.

📈 Key Insights
1. Strong Business Growth
Riders increased by 64.9%
Revenue more than doubled
Profit margin remained extremely high

This indicates strong market demand and efficient operations.

2. Peak Usage Hours

Two major demand peaks were identified:

8 AM — Morning commute
5 PM — Evening commute (highest demand)

This pattern shows the service is heavily used by daily commuters.

3. Seasonal Demand Trends

Highest revenue season:

Fall — 32.1% of total revenue

Lowest revenue season:

Spring — 14.5% of total revenue

This highlights an opportunity for targeted promotions during low-demand periods.

4. Customer Behavior
Registered riders dominate usage
Customer loyalty is increasing
Casual riders represent growth opportunity

This suggests potential for membership conversion strategies.

📊 Dashboard Features

The Power BI dashboard includes:

Revenue and profit analysis
Monthly rider trends
Seasonal performance
Hourly demand patterns
Rider type distribution
Weather impact analysis

The dashboard provides real-time visibility into key business metrics for decision-making.

💡 Business Recommendations
Pricing Strategy

Increase price moderately:

Recommended Range:
$5.49 – $5.99

Demand remained strong after the previous price increase, indicating price flexibility.

Operations Strategy

Focus on peak demand hours:

Deploy more bikes
Increase staffing
Improve station availability

This helps reduce service delays and maximize revenue.

Marketing Strategy

Boost demand in low seasons:

Launch spring promotions
Offer discounts
Partner with local events

These actions can increase ridership during slower periods.

📂 Dataset Information
Dataset	Year	Records
bike_share_yr_0.csv	2021	~17,000
bike_share_yr_1.csv	2022	~17,000
cost_table.csv	Both	Pricing Data

These datasets were combined and analyzed to generate business insights.

🚀 Project Outcomes
Built an end-to-end data analytics workflow
Automated revenue and profit calculations
Identified business growth opportunities
Delivered actionable business recommendations
Created an interactive Power BI dashboard
👤 Author

Data Analyst
SQL | PostgreSQL | Power BI | Data Visualization
