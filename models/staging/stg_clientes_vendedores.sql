with source as (
    select
        cliente_id,
        vendedor_id
    from {{ source('pinski_raw', 'ClientesVendedores') }}
),

renamed as (
    select
        try_cast(cliente_id as int) as cliente_id,
        try_cast(vendedor_id as int) as vendedor_id
    from source
    where cliente_id is not null
      and vendedor_id is not null
)

select * from renamed
