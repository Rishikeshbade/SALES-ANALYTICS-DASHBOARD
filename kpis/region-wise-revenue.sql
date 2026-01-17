-- region revenue
SELECT *
FROM (
    SELECT
        c.region,
        TO_CHAR(o.order_date, 'YYYY') AS year,
        o.total_amount
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
)
PIVOT (
    SUM(total_amount)
    FOR region IN (
        'North' AS NORTH_REVENUE,
        'South' AS SOUTH_REVENUE,
        'East'  AS EAST_REVENUE,
        'West'  AS WEST_REVENUE
    )
);