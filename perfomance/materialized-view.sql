-- create materialized view log
CREATE MATERIALIZED VIEW LOG ON orders
WITH ROWID, SEQUENCE
(order_date, total_amount)
INCLUDING NEW VALUES;

-- create materialized view
CREATE MATERIALIZED VIEW mv_monthly_sales
BUILD IMMEDIATE
REFRESH FAST ON COMMIT
AS
SELECT
    TRUNC(order_date, 'MM') AS sales_month,
    SUM(total_amount) AS monthly_revenue
FROM orders
GROUP BY TRUNC(order_date, 'MM');