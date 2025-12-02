WITH top_products AS (
    SELECT
        p.productkey,
        p.productname,
        SUM(s.quantity * s.netprice * s.exchangerate) AS total_revenue
    FROM sales AS s
    JOIN product AS p ON s.productkey = p.productkey
    WHERE categoryname = 'Computers' AND subcategoryname = 'Desktops'
    GROUP BY p.productkey, p.productname
    ORDER BY total_revenue DESC
)


SELECT
    p.productname,
    DATE_TRUNC('month', s.orderdate)::date AS month,
    ROUND(SUM(s.quantity * s.netprice * s.exchangerate)::NUMERIC, 2) AS monthly_revenue
FROM sales AS s
JOIN product AS p ON s.productkey = p.productkey
WHERE p.productkey IN (SELECT productkey FROM top_products)
GROUP BY p.productname, month
ORDER BY p.productname, month;