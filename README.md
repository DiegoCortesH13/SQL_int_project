# Intermediate SQL - Sales analysis

## Overview

This project demonstrates advanced SQL techniques applied to customer behavior analysis using the Contoso_100k database. Through three complementary analyses—customer segmentation, cohort analysis, and retention tracking—I explored how different customer groups contribute to revenue and identified critical patterns in customer lifecycle behavior.
The analysis reveals significant insights into revenue concentration, declining customer value trends, and systemic retention challenges. By combining segmentation logic with cohort-based tracking, this project showcases practical SQL skills including window functions, CTEs, aggregations, and business logic implementation—all essential for data-driven decision making in customer analytics.

## Business Questions
1. **Customer Segmentation**: Who are our most valuable customers?
2. **Cohort Analysis**: How do different groups generate revenue?
3. **Retention Analysis**: Who hasn't make a purchase recently?


### 1. Customer Segmentation
- Categorized customers based on total lifetime value (LTV)
- Assigned customers the categories of High, Mid and Low.
- Grouped data by segments and calculated the following KPIs:
    - Customer Count
    - Total ltv
    - Segment Average ltv


Query:
 [1_customer_segmentation.sql](1_customer_segmentation.sql)

**Visualization:**

<img src="Images/1_revenue_distribution.png" alt="Customer Segment Distribution" style="width:80%; height:auto">


<img src="Images/1_revenue_efficiency_analysis.png" alt="Customer Segment Distribution" style="width:80%; height:auto">


**Key Findings:**
- High-value segments represent 25% of the Customers an contribute to >65% of the total revenue ($135.43M)
- Mid-value segments represent 50% of the Customers an contribute to 32% of the total revenue ($66.6M)
- Low-value segments represent 25% of the Customers an contribute to 2% of the total revenue ($4.3M)




**Business Insights**

**- High Value Customers**:
These are the **core revenue drivers** of the business, this also means a potential risk factor because losing a tiny fraction of them could mean a big impact for revenue.

*Recommended actions*
    - Retention programs: Exclusive loyalty tier, priority customer service, first access to new collections and products, personalized thank you notes, gifts.
    - Advocacy: Encourage referrals rom this group using high-value incentives (discounts, gift-cards, etc.)

**- Mid Value Customers**:
This is the largest group by customer count, but with a low average LTV ($2.7k vs $10.9k of the high-value customers). These clients represent the **biggest growth opportunity**, a small percentage of these customers that move to the high-value segment would have a great impact in revenue.

*Recommended actions*
    - Up-sell and cross-sell campaigns: Bundle products, offer subscription upgrades, recommend complimentary items ('often bought together')
    - Personalized offers: Study purchase patterns and behavioral data to find their most likely next purchase and target these clients with tailored promotions

**- Low Value Customers**:
This segment also comprises 25% of the customers. The average LTV is only of $351 meaning this group is formed of sporadic or one-time buyers. **High acquisition spend or servicing costs are not justified if retention is low** .

*Recommended actions*
    - Identify potential sub-groups: Study purchase patterns and behavioral data to find which of these clients are the most likely to move up tiers.
    - Reduce acquisition spend: Focus marketing budget on channels that bring customers with potentially higher LTV.



### 2. Cohort analysis
- Tracked revenue and customer count per cohort of customer first purchase date
- Cohorts were grouped by year of first purchase
- Analyzed customer retention at a cohort level

Query [2_cohort_analysis.sql](/2_cohort_analysis.sql)

**Visualization:**

<img src="Images\2_customer_revenue_by_purchase_year.png" alt="Customer Revenue by Purchase Year" style="width:80%; height:auto">


**Key Findings:**
- Revenue per customer shows an alarming decreasing trend over time
    - 2022-2024 cohorts are consistently performing worse than earlier cohorts.
    - NOTE: Although net-revenue is increasing, this is likely due to a larger customer base, which is not reflective of customer value

**Business Insights**
- Value extracted from customers is decreasing and needs further investigation.
- In 2023 we saw a drop in number of customers acquired, which is something to look at in depth.
- With both lower LTV and lower customer acquisition, the company is facing a potential revenue decline.


### 3. Customer Retention
- Business Terms
    - Active Customer: Customers who made  a purchase within the last 6 months
    - Churned Customers: Customers that hasn't made a purchase in over 6 months
- Purpose of the analysis:
    - Identify at-risk customers
    - Enable targeted re-engagement campaigns
    - Measure effectiveness of retention strategies
    - Provide insight into Customer Lifecycle
    

Query [3_customer_retention.sql](/3_retention_analysis.sql)

**Visualization:**

<img src="Images/3_retention_vs_churn.png" alt="Customer Retention vs Churn" style="width:80%; height:auto">


**Key Findings:**
- Cohort Churn stabilizes at around 90% after 2-3 years, indicating a possible long-term retention level.
- Retention rate are consistently low (8-10%) across all cohorts, suggesting that retention issues are systemic and not specific to a particular point in time.
- Newer cohorts (2023 - 2024) show similar behavior signaling that, without intervention, future cohorts will follow the same pattern.

**Business Insights**
- Strengthen early engagement strategies to target the first 1-2 years with loyalty rewards and personalized offers to improve long-term retention.
- Re-engage high value churned customers by sending targeted win-back campaigns as reactivating these cohorts will result in better ROI
- Predict and prevent churn risk and use customer-specific warning indicators to proactively intervene with risky customers before they lapse.


## What I Learned

### Technical SQL Skills:

- **Window Functions:** Used PERCENTILE_CONT() for percentile-based segmentation and ranking functions to categorize customers by lifetime value
- **CTEs, Subqueries & Views:** Structured complex queries with Common Table Expressions to break down multi-step analysis into readable, maintainable code. Also, create table views to make data manipulation much more efficient by only calling the View that I am going to be manipulating.
- **Business Logic Implementation:** Translated business definitions (active vs churned customers, cohort groupings) into SQL logic.

### Analytical Thinking:

- **Risk Assessment:** Recognized revenue concentration risk where 25% of customers drive 66% of revenue
- **Segmentation Strategy:** Understood how different customer tiers require distinct engagement approaches based on their value and behavior
- **Cohort Methodology:** Learned to track customer groups over time to identify lifecycle patterns and retention dynamics

### Business Intelligence:

- **Actionable Insights:** Connected data findings to specific business recommendations (loyalty programs, win-back campaigns, acquisition optimization)
- **Stakeholder Communication:** Structured findings to highlight both opportunities (mid-tier growth potential) and risks (declining cohort performance)
- **ROI Thinking:** Prioritized recommendations based on potential impact, such as focusing retention efforts on high-value customers for better returns

This project reinforced that effective data analysis requires both technical SQL proficiency and the ability to translate numbers into strategic business actionables.