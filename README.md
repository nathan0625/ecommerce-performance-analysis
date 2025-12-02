# Ecommerce Performance Report

## Overview
MegaByte is a global eCommerce retailer specializing in consumer electronics and accessories. Established in 2015, the company has steadily expanded its product offerings and international reach. Throughout its growth, MegaByte navigated significant challenges, including the COVID-19 pandemic and the rapid surge in online shopping that followed.

To date, the business has served nearly 105,000 customers across more than 83,000 transactions, generating over $206 million in revenue. The available eCommerce dataset includes a wide range of sales, product, and customer metrics across multiple dimensions.

This analysis evaluates MegaByte’s performance from 2015 to 2024. The resulting insights provide a comprehensive understanding of long-term trends and will support internal teams in optimizing sales strategy, improving customer growth, and informing future business decisions. The key insights and recommendations focus on the following areas:

## Northstar Metrics
**1. Sales trends:** Examined core performance metrics—including total sales revenue, order volume, and average order value (AOV) to evaluate overall business growth over time.

**2. Product performance:** Analyzed category- and brand-level performance to support strategic merchandising, pricing, and inventory decisions.

**3. Customer segmentation & Cohort analysis:** Identified high-value customer groups and assessed purchasing behavior to uncover patterns that drive retention and lifetime value.

<h2 style="text-align:center;">Executive Summary</h2>

![image_name](images/monthly_sales_revenue_2015_2024.png)

**1. Revenue Growth and Peak Performance:**
- Revenue has shown a steady upward trajectory since the store launched in 2015.
- February 2022 recorded the highest monthly revenue to date ($4.8M), making it the strongest month in company history.
- There is always a significant spike in sales in February of each year.

**2. Declining Trends**
- Sales declined notably in 2020, aligning with disruptions caused by the COVID-19 pandemic.
- Strong Q1 starts are typically followed by weaker performance in March and April.
- April months consistently records dips in sales across all years - Even in the top-performing 2022 year. Sales dropped by 38% from March to April ($2.8M -> 1.7M)

**3. Quarterly Insights & Seasonal Trends**
- Q1 and Q4 are reliably strong quarters, driven by major seasonal events such as holiday shopping and back-to-school demand in the consumer electronics market.

**4. Key Takeaways & Recommendations**
- Investigate the recurring revenue decline in April (e.g., shifts in consumer demand, competitive pressures, inventory constraints, or operational factors).
- Capitalize on high-performing periods (February, Q1, and Q4) by optimizing marketing, promotions, and inventory planning.
- Reevaluate overall business strategy for 2024 with a focus on promotions, product assortment, and customer engagement to restore growth momentum.

<h2 style="text-align:center;">Dataset Structure and ERD (Entity Relationship Diagram)</h2>

The database structure consists of 6 tables: sales, product, customer, date, store, and currencyexchange, with a total row count of 402,432 records. 

![image_name](/images/ERD.png)


<h2 style="text-align:center;">Insights Deep-Dive</h2>

<h2 style="text-align:center;">Sales Trend</h2>

![image_name](/images/sales_insight_sales_rev.png)
**Sales Revenue**
- 2022 was the strongest year on record, generating $44.8M in revenue.
- Month-to-month sales patterns remain consistent across all years, suggesting predictable consumer spending behaviour and reliable forecasting opportunities.
- Revenue has trended downward since 2022. Even February revenue has steadily declined ($4.8M → $4.7M → $3.5M).
- Low-performing months such as March and April are reaching even lower levels, reinforcing the downward trend.
- Sales are likely to continue dropping without intervention.

![image_name](/images/sales_insight_aov.png)
**Average Order Value**
- AOV peaked near the all-time high of $2,913 in 2016, 2017, and 2019 but has shown an overall downward trend.
- After dropping in 2020, AOV rebounded to average levels in 2021 but has been declining steadily since.
- Even during the record-breaking revenue year of 2022, AOV continued to fall.
- 2023 marked the lowest AOV on record at $2,136, which is $393 below the historical average.

![image_name](/images/sales_insight_num_orders.png)
**Order Volume**
- Order volume closely mirrors sales revenue, indicating that revenue fluctuations are driven more by changes in order count than by AOV.
- Total orders increased 128% from 2021 to 2022, reaching an all-time high of 18.8K—suggesting more transactions, but for lower-priced items.
- Order volume appears to be normalizing post-pandemic, following the surge in eCommerce activity seen during 2020–2022.

## Category and Product Performance
![image_name](/images/category_mix.png)
- The Computer category has been the largest revenue driver, generating $90M since 2015 and accounting for 44% of total sales.
- Cellphones rank second with $31M in revenue, representing 16% of overall sales.
- Computer revenue share peaked in 2019 and has been gradually declining since, indicating potential market saturation or shifting customer preferences.
- Cellphone sales, however, show a consistent upward trend, suggesting growing consumer demand in this category.
- Cameras and camcorders have never regained the revenue levels seen in 2015. Possibly correlated to rise in better camera capabilities in smartphones.

![image_name](/images/AW_VS_WWI_computer_sales.png)
### Computer Comparison
- Computer revenue from Adventure Works (AW) and Wide World Importers (WWI) is nearly identical, at $31.3M and $31M, respectively.
- The WWI PC2.33 X2330 Silver model delivered consistently strong sales across all years, generating $1,978,564, making it the highest-revenue product overall.
- The top eight computer products are dominated by the WWI X2300 series and the Adventure Works XD233 line, highlighting strong demand for these model families.
- The WWI PC1.60 E1600 had the lowest sales within the computer category, generating $354,220 in total revenue, with declining performance while other models peaked.

### Brand Comparison
- When including all product categories, Adventure Works leads overall, generating $46.5M, which is $11.7M more than WWI’s $34.8M.
- Adventure Works’ advantage is largely driven by their TV and Video category, which contributed $14M in sales.
- WWI underperforms in Home Appliances, generating only $200K, compared to $1.1M from Adventure Works.
- In terms of profitability, WWI holds the second-highest profit margin at 69%, outperforming Adventure Works’ margin of 54%.

<h2 style="text-align:center;">Cohort Analysis</h2>

## Cohort Revenue
![image_name](/images/cohort_revenue.png)

Customers were grouped into cohorts by their year of first purchase.
- Revenue per customer has been declining, with cohorts from 2022–2024 spending noticeably less than earlier cohorts.
- Despite this decline in customer value, total net revenue has increased, likely driven by growth in the overall customer base.
- Customer acquisition dropped sharply, falling 34.7% from 2022 (9K customers) to 2023 (5.8K customers).
- The combination of declining customer lifetime value (LTV) and decreasing acquisition rates signals a potential future revenue decline if not addressed.


## Customer Segmentation
![image_name](/images/customer_segmentation_ltv_distribution.png)

Customers were categorized based on their total lifetime value (LTV)

- The high-value segment (25% of customers) contributes 66% of total revenue ($135.4M).
- The mid-value segment (50% of customers) accounts for 32% of revenue ($66.6M).
- The low-value segment (25% of customers) generates only 2% of revenue ($4.3M).
- Retaining high-value customers is particularly important, as the loss of even a small number of these customers has a disproportionately large impact on total revenue.

## Customer Retention
![image_name](/images/customer_retention_churn_rate.png)

- Cohort churn stabilizes at approximately 90% after 2–3 years, indicating a predictable long-term retention curve.
- Retention rates remain consistently low (8–10%) across all cohorts, suggesting that retention challenges are widespread and not tied to specific years.
- Recent cohorts (2022–2023) follow similar churn patterns, indicating that future cohorts are likely to experience the same trajectory without targeted retention initiatives.

## Recommendations
Based on the uncovered insights, here are actionable items that the company can take away from this analysis.

### Sales
- Address recurring revenue dips in March and April by increasing promotional activity and targeted marketing during these low-sales periods.
- Analyze the strategies that consistently make February a high-performing month and replicate these tactics across other months where possible.


### Products & Category
- Optimize inventory around high-performing products to ensure consistent availability.
    - The WWI X2300 series and the Adventure Works XD233 lines are the strongest products. What makes these PCs standout?

- Renegotiate margin terms with Adventure Works, the top revenue-generating brand. With better margins, increasing brand visibility can strengthen profitability without increasing unit sales.
- Reduce or phase out slow-moving SKUs—such as the WWI PC1.60 E1600—using price markdowns to decrease carrying costs.

- Deprioritize underperforming categories, particularly Cameras and Camcorders. There are a hundred low-priced digital camera SKUs (<$300) with declining consumer demand.

### Customers
**Customer Value Optimization**
- Enhance or expand the VIP program for the 12,373 high-value customers who account for 66% of total revenue.
- Develop personalized sales funnels aimed at converting mid-value customers into high-value customers — a potential uplift from $66.6M to $135.4M.
- Re-engage low-performing 2022–2024 cohorts to prevent further declines in customer lifetime value.

**Customer retention and churn prevention**
- Investigate the sharp decline in customer acquisition in 2023 to identify and resolve underlying issues.
- Prioritize retention efforts for high-value customers, as losing even a small number has a significant long-term revenue impact.
- Implement tailored, proactive intervention strategies for key customer segments (Loyal, At-risk, Dormant) to reduce churn before customers lapse.

## Technical Details
- **Database:** PostgreSQL
- **Analysis Tools:** PostgreSQL, DBeaver, PGadmin
- **Visualization:** Excel