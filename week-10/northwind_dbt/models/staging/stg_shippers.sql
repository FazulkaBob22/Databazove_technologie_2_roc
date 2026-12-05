-- Active: 1790185795336@@127.0.0.1@5432@movielens_dbt
SELECT
    TRIM(shipperid)::INT AS shipper_id,
    TRIM(shippername) AS shipper_name,
    TRIM(phone) AS phone
FROM {{ source('bronze', 'shippers') }}