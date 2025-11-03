
--title: SALES COPY
WITH sales_copy AS (
	SELECT
		*
	FROM
		sales s
)
SELECT
	*
FROM
	sales_copy;


--title:CUSTOMER COUNT
SELECT 
	count(*)
FROM 
	customer c ;


--- CREATE VIEW
	CREATE VIEW daily_revenue AS
SELECT 	
	orderdate,
	SUm(quantity * netprice * exchangerate) AS total_revenue
FROM sales
GROUP BY orderdate;

SELECT *
FROM daily_revenue;

CREATE VIEW cohort_analysis AS
WITH customer_revenue AS (
	
	SELECT
		s.customerkey,
		s.orderdate,
		SUM(s.quantity*s.netprice*s.exchangerate) AS total_net_revenue,
		COUNT(s.orderkey) AS total_orders,
		c.countryfull,
		c.givenname,
		c.surname
	FROM
		sales s
	LEFT JOIN customer c ON c.customerkey = s.customerkey 
	GROUP BY 	
		s.customerkey,
		s.orderdate,
		c.countryfull,
		c.givenname,
		c.surname
)
SELECT 
	*,
	MIN(orderdate) OVER (PARTITION BY cr.customerkey) AS first_purchase_date,
	EXTRACT(YEAR FROM MIN(orderdate) OVER (PARTITION BY cr.customerkey)) AS cohort_year
FROM customer_revenue cr
;

DROP VIEW cohort_analysis;