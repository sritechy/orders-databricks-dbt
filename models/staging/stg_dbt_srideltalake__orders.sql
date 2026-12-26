with source as (

    select * from {{ source('sridbrick_schema_raw', 'raw_orders') }}

),

renamed as (

    select
        id                                              as order_id,
        customer_id,
        cast(ordered_at as timestamp)                   as ordered_at,
        cast(ordered_at as date)                        as order_date,
        lower(trim(status))                             as order_status,
        cast(shipping_cents / 100 as decimal(16,2))     as shipping_amount
    from source

)

select * from renamed