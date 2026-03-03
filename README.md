# Data Warehouse Project

## Description
This project is a Data Warehouse implementation for a sample business scenario. It includes ETL processes for multiple dimensions and a fact table, implemented using SSIS and Python.

## Data Sources
- Orders table
- Order Details table
- Customers table
- Employees table
- Products table
- Shippers table

## Data Warehouse Schema
- Dimensions:
  - dim_date
  - dim_customer
  - dim_employee
  - dim_product
  - dim_shipper
- Fact Table:
  - fact_orders


## ETL Processes
- Extract, Transform, Load (ETL) using SSIS packages and Python scripts.
- Handling null values in dates using a default surrogate key.
- Lookup transformations for foreign key relationships.
- Slowly Changing Dimensions (SCD Type 2) implemented for customer and product dimensions to track historical changes.

## Usage
1. Run dimension ETL packages first (either SSIS or Python implementations).
2. Then run the fact ETL package.
3. Ensure that the date surrogate key exists in `dim_date` for null date handling.
4. Verify data integrity using SQL validation queries.