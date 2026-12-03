{{ config(materialized='view') }}

WITH source AS (

    SELECT *
    FROM {{ source('raw', 'customers') }}

),

renamed AS (

    SELECT
        CUSTOMER_ID AS customer_id,
        TRIM(CUSTOMER_NAME) AS customer_name,
        LOWER(TRIM(EMAIL)) AS email,
        INITCAP(TRIM(CITY)) AS city,
        AGE AS age,
        CREATED_AT AS created_at

    FROM source

),

cleaned AS (

    SELECT *
    FROM renamed
    WHERE customer_id IS NOT NULL
      AND age >= 0

)

SELECT *
FROM cleaned
QUALIFY ROW_NUMBER() OVER (
    PARTITION BY customer_id
    ORDER BY created_at DESC
) = 1
