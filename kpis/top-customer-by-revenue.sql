-- top customer revenue
SELECT customer_name,
       total_spent,
       rank_no
FROM (
    SELECT
        c.customer_name,
        SUM(o.total_amount) AS total_spent,
        RANK() OVER (ORDER BY SUM(o.total_amount) DESC) AS rank_no
    FROM customers c
    JOIN orders o
      ON c.customer_id = o.customer_id
    GROUP BY c.customer_name
)
WHERE rank_no <= 5
ORDER BY rank_no;