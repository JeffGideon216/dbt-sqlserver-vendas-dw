with source as (
    select
        id,
        descricao
    from {{ source('pinski_raw', 'CategoriaProduto') }}
),

renamed as (
    select
        id as categoria_id,
        trim(descricao) as nome_categoria
    from source
)

select * from renamed
