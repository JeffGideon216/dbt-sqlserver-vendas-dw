with itens as (
    select * from {{ ref('stg_itens_vendas') }}
),

vendas as (
    select * from {{ ref('stg_vendas') }}
),

produto as (
    select
        produto_id,
        custo_unitario
    from {{ ref('stg_produto') }}
)

select
    i.item_venda_id,
    i.vendas_id,
    v.data_venda,
    v.nfe,
    v.cliente_id,
    i.produto_id,
    i.item_quantidade,
    i.valor_unitario,
    cast(i.item_quantidade * i.valor_unitario as decimal(18, 2)) as valor_total_item,
    cast(i.item_quantidade * coalesce(p.custo_unitario, 0) as decimal(18, 2)) as custo_total_item,
    cast(
        (i.item_quantidade * i.valor_unitario) - (i.item_quantidade * coalesce(p.custo_unitario, 0))
        as decimal(18, 2)
    ) as margem_bruta_item,
    v.nf_desconto
from itens i
inner join vendas v
    on i.vendas_id = v.vendas_id
left join produto p
    on i.produto_id = p.produto_id
