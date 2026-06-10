{{ config(materialized='table',transient=false) }}

WITH tb1 as(
    select
    id as customer_id,
    first_name as name,
    last_name as surname
    from {{source('datafeed_shared_schema','raw_customer')}})
select * from tb1
