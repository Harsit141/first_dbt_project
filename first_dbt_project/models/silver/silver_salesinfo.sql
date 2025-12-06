
WITH sales as 
(
    SELECT 
        sales_id,
        product_sk,
        customer_sk,
        {{ multiply('unit_price', 'quantity') }} as calculated_gross_amount,
        gross_amount,
        payment_method
    FROM 
        {{ ref('bronze_sales') }}
),
products as 
(
    SELECT product_sk,
        category
    FROM 
        {{ ref('bronze_product') }}
),
customers as 
(
    SELECT 
        customer_sk,
        gender
    FROM 
        {{ ref('bronze_customers') }}
),
joined_query as 
(
SELECT 
    s.sales_id,
    s.calculated_gross_amount,
    s.gross_amount,
    s.payment_method,
    p.category,
    c.gender
FROM
    sales s
JOIN products p
    ON s.product_sk = p.product_sk
JOIN customers c
    ON s.customer_sk = c.customer_sk
)
SELECT 
    category,
    gender,
    SUM(gross_amount) as total_sales
FROM 
    joined_query
GROUP BY
    category,
    gender
ORDER BY
    total_sales DESC