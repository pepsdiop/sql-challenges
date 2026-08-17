-- Ranking products by sales volume per category
SELECT 
    p.category,
    p.name,
    SUM(s.quantity) AS total_sold,
    RANK() OVER (PARTITION BY p.category ORDER BY SUM(s.quantity) DESC) AS rank_in_category
FROM products p
JOIN sales s ON p.id = s.product_id
GROUP BY p.category, p.name;

-- Year-over-year growth comparison (CTE + Window)
WITH yearly_sales AS (
    SELECT 
        EXTRACT(YEAR FROM sale_date) AS year,
        product_id,
        SUM(quantity) AS total_qty
    FROM sales
    GROUP BY year, product_id
)
SELECT 
    year,
    product_id,
    total_qty,
    LAG(total_qty, 1) OVER (PARTITION BY product_id ORDER BY year) AS prev_year_qty
FROM yearly_sales;