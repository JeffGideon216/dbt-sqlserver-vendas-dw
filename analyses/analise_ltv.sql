/*
    Análise de LTV (Lifetime Value) por Cliente
    - Não materializada no SQL Server (pasta analyses/ do dbt).
    - Calcula receita acumulada, margem bruta, ticket médio e tempo de relacionamento.
*/

with resumo_cliente as (
    select
        f.cliente_id,
        c.nome_cliente,
        c.cidade,
        c.uf,
        c.regiao,
        min(f.data_venda) as primeira_compra,
        max(f.data_venda) as ultima_compra,
        datediff(month, min(f.data_venda), max(f.data_venda)) + 1 as meses_relacionamento,
        count(distinct f.vendas_id) as total_pedidos,
        sum(f.item_quantidade) as total_itens,
        sum(f.valor_total_item) as ltv_receita_bruta,
        sum(f.margem_bruta_item) as ltv_margem_bruta
    from {{ ref('fct_vendas') }} f
    inner join {{ ref('dim_cliente') }} c
        on f.cliente_id = c.cliente_id
    group by
        f.cliente_id,
        c.nome_cliente,
        c.cidade,
        c.uf,
        c.regiao
)

select
    cliente_id,
    nome_cliente,
    cidade,
    uf,
    regiao,
    primeira_compra,
    ultima_compra,
    meses_relacionamento,
    total_pedidos,
    total_itens,
    ltv_receita_bruta,
    ltv_margem_bruta,
    cast(ltv_receita_bruta / nullif(total_pedidos, 0) as decimal(18, 2)) as ticket_medio,
    cast(ltv_receita_bruta / nullif(meses_relacionamento, 0) as decimal(18, 2)) as receita_media_mensal
from resumo_cliente
order by ltv_receita_bruta desc;
