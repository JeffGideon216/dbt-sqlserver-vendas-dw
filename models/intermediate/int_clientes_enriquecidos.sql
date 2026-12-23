with cliente as (
    select * from {{ ref('stg_cliente') }}
),

geografia as (
    select * from {{ ref('stg_geografia') }}
),

regioes as (
    select * from {{ ref('stg_regioes_brasil') }}
)

select
    c.cliente_id,
    c.nome_cliente,
    g.geografia_id,
    g.cidade,
    g.uf,
    g.estado,
    coalesce(r.regiao, 'Não Informado') as regiao
from cliente c
left join geografia g
    on c.geografia_id = g.geografia_id
left join regioes r
    on g.uf = r.uf
