WITH yearly_category_revenue AS (
	SELECT
		EXTRACT(YEAR FROM orderdate) AS YEAR,
		categoryname,
		ROUND(SUM(quantity * netprice * exchangerate)::NUMERIC, 0) AS total_revenue
	FROM
		product AS p
	LEFT JOIN sales AS s
	ON
		p.productkey = s.productkey
	GROUP BY
		YEAR,
		categoryname
	ORDER BY
		YEAR,
		total_revenue
)

SELECT
		YEAR,
		categoryname,
		total_revenue,
		ROUND(100*total_revenue/SUM(total_revenue) OVER(PARTITION BY year),2) AS percentage_revenue,
		RANK() OVER(PARTITION BY YEAR ORDER BY total_revenue DESC) AS RANK

FROM 	
	yearly_category_revenue;

