/* HOW  DO DIFFERENT CUSTOMER GROUPS GENERATE REVENUE?
 * 
 * 
 * 
 * 
 * 
 */


--TOTAL REVENUE AND CUSTOMER COUNT PER COHORT
SELECT
	cohort_year,
	sum(total_net_revenue) AS total_revenue,
	count(DISTINCT customerkey) AS total_customers,
	sum(total_net_revenue) / count(DISTINCT customerkey) AS customer_revenue
FROM
	cohort_analysis
WHERE 
	orderdate = first_purchase_date
GROUP BY
	cohort_year
ORDER BY
	1
