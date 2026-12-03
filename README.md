# E-commerce Data Transformation using dbt and Snowflake

## Project Overview
An end-to-end data transformation project using dbt Core and Snowflake to clean, validate, and transform e-commerce customer and order data.

## Technologies
- dbt Core
- Snowflake
- SQL
- Git and GitHub

## Project Architecture
RAW Sources → STAGING Models → MARTS Models → Analytics

## dbt Models

### Staging
- **stg_customers:** Cleans customer data, standardizes columns, removes invalid ages and duplicate customer records.
- **stg_orders:** Standardizes order data and removes invalid and duplicate order records.

### Marts
- **dim_customers:** Combines customer information with completed-order counts and order amounts.

## Data Quality
Implemented dbt tests:
- Unique
- Not null

## Project Execution
```bash
dbt debug
dbt run
dbt test
dbt build
```

## Snowflake Output
Final analytics table:

`DATA_ENGINEERING_DB.DBT_DEV.DIM_CUSTOMERS`

## Learning Outcomes
- Configuring dbt with Snowflake
- Defining sources
- Building staging and mart models
- Using ref() and source()
- Data cleaning and deduplication
- Implementing data quality tests
- Managing project code using Git