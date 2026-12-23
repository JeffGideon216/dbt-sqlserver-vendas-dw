select
    cliente_id,
    nome_cliente,
    geografia_id,
    cidade,
    uf,
    estado,
    regiao
from {{ ref('int_clientes_enriquecidos') }}
