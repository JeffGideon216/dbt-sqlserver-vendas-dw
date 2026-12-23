/*
    Análise RFV (Recência, Frequência e Valor)
    - Não materializada no SQL Server (pasta analyses/ do dbt).
    - Pontua cada cliente de 1 a 5 (NTILE) e classifica em segmentos de negócio.
*/

with data_referencia as (
    select max(data_venda) as dt_ref
    from {{ ref('fct_vendas') }}
),

metricas_cliente as (
    select
        f.cliente_id,
        c.nome_cliente,
        c.uf,
        c.regiao,
        datediff(day, max(f.data_venda), r.dt_ref) as recencia_dias,
        count(distinct f.vendas_id) as frequencia_pedidos,
        sum(f.valor_total_item) as valor_total
    from {{ ref('fct_vendas') }} f
    inner join {{ ref('dim_cliente') }} c
        on f.cliente_id = c.cliente_id
    cross join data_referencia r
    group by
        f.cliente_id,
        c.nome_cliente,
        c.uf,
        c.regiao,
        r.dt_ref
),

scores as (
    select
        *,
        ntile(5) over (order by recencia_dias desc) as score_r, -- menor recência = maior nota
        ntile(5) over (order by frequencia_pedidos asc) as score_f,
        ntile(5) over (order by valor_total asc) as score_v
    from metricas_cliente
)

select
    cliente_id,
    nome_cliente,
    uf,
    regiao,
    recencia_dias,
    frequencia_pedidos,
    valor_total,
    score_r,
    score_f,
    score_v,
    case
        when score_r >= 4 and score_f >= 4 and score_v >= 4 then 'Campeões'
        when score_r >= 3 and score_f >= 3 then 'Clientes Leais'
        when score_r >= 4 and score_f <= 2 then 'Novos / Promissores'
        when score_r <= 2 and score_f >= 3 then 'Em Risco'
        else 'Hibernando / Perdidos'
    end as segmento_rfv
from scores
order by valor_total desc;
