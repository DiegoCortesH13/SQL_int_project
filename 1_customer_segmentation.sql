WITH customer_ltv as (
SELECT
	customerkey,
    CONCAT(givenname, ' ', surname) AS customer_name,
    ROUND(sum(total_net_revenue)::NUMERIC,2) as total_ltv
FROM
	cohort_analysis
GROUP BY
1,2
),
customer_percentiles AS (
SELECT
    PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY total_ltv) AS low_ltv,
    PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY total_ltv) AS high_ltv
FROM
    customer_ltv
), 
segment_values AS (
SELECT
    customerkey,
    customer_name,
    total_ltv,
    CASE WHEN 
        total_ltv > cp.high_ltv THEN '3. High Value'
        WHEN total_ltv BETWEEN cp.low_ltv AND cp.high_ltv THEN '2. Medium Value'
        ELSE '1. Low Value' END AS customer_segment
FROM
    customer_ltv cl,
    customer_percentiles cp
), 
final_segmentation AS (
SELECT
	customer_segment,
	SUM(total_ltv) AS total_ltv
FROM
	segment_values
GROUP BY
	customer_segment 
ORDER BY 1
)
SELECT 
    customer_segment,
    total_ltv,
    ROUND(total_ltv / SUM(total_ltv) OVER (),2) AS ltv_proportion
FROM
    final_segmentation;