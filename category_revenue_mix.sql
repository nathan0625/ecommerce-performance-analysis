-- title: Category Revenue Mix Per Year
SELECT
	EXTRACT(YEAR FROM s.orderdate) AS YEAR,
	p.categoryname,
	ROUND(SUM(s.quantity * s.netprice * s.exchangerate)::NUMERIC, 0) AS total_revenue
FROM sales AS s
LEFT JOIN product AS p
ON s.productkey = p.productkey
GROUP BY YEAR, p.categoryname
ORDER BY YEAR ASC, total_revenue DESC,p.categoryname;

-- title: Adventure Works vs Wide World Importers revenue
SELECT
	p.brand,
	p.categoryname,
	ROUND(SUM(s.quantity * s.netprice * s.exchangerate)::NUMERIC, 0) AS total_revenue
FROM sales AS s
LEFT JOIN product AS p
ON s.productkey = p.productkey
WHERE p.brand IN ('Adventure Works', 'Wide World Importers')
GROUP BY p.brand, p.categoryname
ORDER BY total_revenue DESC;