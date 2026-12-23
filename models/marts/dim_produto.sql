select
    produto_id,
    nome_produto,
    tamanho,
    custo_unitario,
    categoria_id,
    nome_categoria
from {{ ref('int_produtos_enriquecidos') }}
