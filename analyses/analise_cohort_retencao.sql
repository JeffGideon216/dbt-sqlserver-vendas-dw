/*
    Análise de Cohort (Retenção Mensal de Clientes)
    - Não materializada no SQL Server (pasta analyses/ do dbt).
    - Mede quantos clientes que compraram pela 1ª vez em um mês (cohort_mes)
      voltaram a comprar nos meses seguintes (indice_mes = 0, 1, 2...).
*/

with compras_mensais as (
    select distinct
        cliente_id,
        datefromparts(year(data_venda), month(data_venda), 1) as mes_compra
    from {{ ref('fct_vendas') }}
),

primeira_compra as (
    select
        cliente_id,
        min(mes_compra) as cohort_mes
    from compras_mensais
    group by cliente_id
),

cohort_atividade as (
    select
        p.cohort_mes,
        datediff(month, p.cohort_mes, c.mes_compra) as indice_mes,
        c.cliente_id
    from primeira_compra p
    inner join compras_mensais c
        on p.cliente_id = c.cliente_id
)

select
    cohort_mes,
    indice_mes,
    count(distinct cliente_id) as qtd_clientes_ativos
from cohort_atividade
group by
    cohort_mes,
    indice_mes
order by
    cohort_mes,
    indice_mes;
