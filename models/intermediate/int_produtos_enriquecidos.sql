with produto as (
    select * from {{ ref('stg_produto') }}
),

categoria as (
    select * from {{ ref('stg_categoria_produto') }}
)

select
    p.produto_id,
    p.nome_produto,
    p.tamanho,
    p.custo_unitario,
    p.categoria_id,
    coalesce(c.nome_categoria, 'Sem Categoria') as nome_categoria
from produto p
left join categoria c
    on p.categoria_id = c.categoria_id
