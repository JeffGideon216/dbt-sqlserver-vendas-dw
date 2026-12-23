select
    vendedor_id,
    nome_vendedor,
    supervisor_id,
    nome_supervisor,
    gerente_id,
    nome_gerente
from {{ ref('int_vendedores_enriquecidos') }}
