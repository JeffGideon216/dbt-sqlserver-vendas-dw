with source as (
    select
        id,
        geografia_id,
        descricao
    from {{ source('pinski_raw', 'Cliente') }}
),

renamed as (
    select
        id as cliente_id,
        geografia_id,
        trim(descricao) as nome_cliente
    from source
)

select * from renamed
