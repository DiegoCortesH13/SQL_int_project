
WITH customer_last_purchase AS (SELECT
	customerkey,
	CONCAT(givenname, ' ', surname) AS customer_name,
	orderdate,
	ROW_NUMBER() OVER(PARTITION BY customerkey ORDER BY orderdate DESC) AS purchase_num,
	first_purchase_date,
	cohort_year
FROM
	cohort_analysis
),
customer_classification AS (
SELECT
	customerkey, 
	customer_name,
	first_purchase_date,
	orderdate AS last_purchase_date,
	cohort_year,
	CASE 
		WHEN orderdate < (SELECT MAX(orderdate) FROM cohort_analysis)  - INTERVAL '6 months' THEN 'Churned'
		ELSE 'Active' 
	END AS customer_status
FROM
	customer_last_purchase 
WHERE purchase_num = 1
	AND first_purchase_date < (SELECT MAX(orderdate) FROM cohort_analysis)  - INTERVAL '6 months'
)
SELECT 
	cohort_year,
	customer_status,
	COUNT(customerkey) AS num_customers,
	SUM(COUNT(customerkey)) OVER(PARTITION BY cohort_year) AS total_customers,
	ROUND(COUNT(customerkey) / SUM(COUNT(customerkey)) OVER(PARTITION BY cohort_year),2) AS status_percentage   
FROM
	customer_classification 
GROUP BY 
	cohort_year, customer_status ;

	
	
