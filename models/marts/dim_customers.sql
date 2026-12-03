{{ config(materialized='table') }}

WITH customers AS (

    SELECT *
    FROM {{ ref('stg_customers') }}

),

orders AS (

    SELECT
        customer_id,
        COUNT(order_id) AS total_orders,
        SUM(order_amount) AS total_order_amount

    FROM {{ ref('stg_orders') }}
    WHERE order_status = 'COMPLETED'
    GROUP BY customer_id

)

SELECT
    c.customer_id,
    c.customer_name,
    c.email,
    c.city,
    c.age,
    COALESCE(o.total_orders, 0) AS total_orders,
    COALESCE(o.total_order_amount, 0) AS total_order_amount

FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id