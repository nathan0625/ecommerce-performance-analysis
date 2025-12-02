-- title: Monthly Sales Revenue
WITH monthly_revenue AS (
	SELECT
				EXTRACT(YEAR FROM orderdate) AS YEAR,
				EXTRACT(MONTH FROM orderdate) AS MONTH,
				ROUND(SUM(quantity * netprice * exchangerate)::NUMERIC, 0) AS total_revenue,
				COUNT(DISTINCT orderkey) AS num_orders
		FROM
				sales
		GROUP BY
			YEAR,
			MONTH
		ORDER BY YEAR ASC, MONTH ASC
	)
	
SELECT
    year,
    month,
    total_revenue,
    ROUND(AVG(total_revenue) OVER (), 0) AS avg_yearly_revenue,
    total_revenue / num_orders AS avg_aov,
    ROUND(AVG(total_revenue / num_orders) OVER (), 0) AS avg_monthly_aov,
    num_orders,
    ROUND(AVG(num_orders) OVER (), 0) AS avg_monthly_orders
FROM monthly_revenue
ORDER BY year ASC, month ASC;
