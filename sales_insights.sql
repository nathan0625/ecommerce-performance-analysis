WITH yearly_net_revenue AS (
	SELECT
		EXTRACT(YEAR FROM orderdate) AS year,
		ROUND(SUM(quantity * netprice * exchangerate)::NUMERIC,0) AS total_net_revenue,
		COUNT(DISTINCT orderkey) AS num_orders
	FROM sales
	GROUP BY YEAR
	ORDER BY YEAR ASC
)

SELECT
	year,
	total_net_revenue,
	ROUND((total_net_revenue - LAG(total_net_revenue) OVER (ORDER BY year))
    / NULLIF(LAG(total_net_revenue) OVER (ORDER BY year), 0) * 100,2)
	AS yoy_growth_percent,
	ROUND(total_net_revenue / num_orders,2) AS avg_order_value,
	num_orders
FROM yearly_net_revenue
ORDER BY YEAR;
