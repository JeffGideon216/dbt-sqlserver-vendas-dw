with source as (
    select
        id,
        vendas_id,
        produto_id,
        item_quantidade,
        valor_unitario,
        valor_bruto
    from {{ source('pinski_raw', 'ItensVendas') }}
),

renamed as (
    select
        id as item_venda_id,
        vendas_id,
        produto_id,
        coalesce(item_quantidade, 0) as item_quantidade,
        cast(valor_unitario as decimal(18, 2)) as valor_unitario,
        cast(valor_bruto as decimal(18, 2)) as valor_bruto
    from source
    where id is not null
)

select * from renamed
