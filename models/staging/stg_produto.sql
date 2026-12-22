with source as (
    select
        id,
        categoria_id,
        descricao,
        tamanho,
        custoUnitario
    from {{ source('pinski_raw', 'Produto') }}
),

renamed as (
    select
        id as produto_id,
        categoria_id,
        trim(descricao) as nome_produto,
        trim(tamanho) as tamanho,
        cast(custoUnitario as decimal(18, 2)) as custo_unitario
    from source
)

select * from renamed
