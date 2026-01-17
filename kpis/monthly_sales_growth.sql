-- create common expression table
WITH monthly_sales AS (
    SELECT
        TRUNC(order_date, 'MM') AS sales_month,
        SUM(total_amount) AS monthly_revenue
    FROM orders
    GROUP BY TRUNC(order_date, 'MM')
),
growth_calc AS (
    SELECT
        sales_month,
        monthly_revenue,
        LAG(monthly_revenue)
            OVER (ORDER BY sales_month) AS prev_month_revenue
    FROM monthly_sales
)
SELECT
    TO_CHAR(sales_month, 'YYYY-MM') AS sales_month,
    monthly_revenue,
    ROUND(
        (monthly_revenue - prev_month_revenue)
        / prev_month_revenue * 100,
        2
    ) AS growth_percentage
FROM growth_calc
ORDER BY sales_month;