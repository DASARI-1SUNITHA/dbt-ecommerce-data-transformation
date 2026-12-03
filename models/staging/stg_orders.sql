{{ config(materialized='view') }}

WITH source AS (

    SELECT *
    FROM {{ source('raw', 'orders') }}

),

renamed AS (

    SELECT
        ORDER_ID AS order_id,
        CUSTOMER_ID AS customer_id,
        ORDER_AMOUNT AS order_amount,
        UPPER(TRIM(ORDER_STATUS)) AS order_status,
        ORDER_DATE AS order_date

    FROM source

),

cleaned AS (

    SELECT *
    FROM renamed
    WHERE order_id IS NOT NULL
      AND customer_id IS NOT NULL
      AND order_amount > 0

)

SELECT *
FROM cleaned
QUALIFY ROW_NUMBER() OVER (
    PARTITION BY order_id
    ORDER BY order_date DESC
) = 1