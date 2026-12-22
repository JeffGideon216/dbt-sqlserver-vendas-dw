with source as (
    select
        id,
        descricao,
        supervisor_id
    from {{ source('pinski_raw', 'Vendedor') }}
),

renamed as (
    select
        id as vendedor_id,
        trim(descricao) as nome_vendedor,
        supervisor_id
    from source
)

select * from renamed
