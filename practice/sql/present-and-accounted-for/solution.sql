SELECT
    a.product_name,
    COALESCE(
        SUM(
            CASE
                WHEN a.category = 'Electronics' THEN b.total_amount
            END
        ),
        0
    ) AS electronics_total
FROM products AS a
LEFT JOIN transactions AS b
    ON a.product_id = b.product_id
GROUP BY a.product_name
ORDER BY electronics_total DESC;
