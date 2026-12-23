with vendedor as (
    select * from {{ ref('stg_vendedor') }}
),

supervisor as (
    select * from {{ ref('stg_supervisor') }}
)

select
    v.vendedor_id,
    v.nome_vendedor,
    v.supervisor_id,
    coalesce(s.nome_supervisor, 'Sem Supervisor') as nome_supervisor,
    s.gerente_id,
    coalesce(s.nome_gerente, 'Sem Gerente') as nome_gerente
from vendedor v
left join supervisor s
    on v.supervisor_id = s.supervisor_id
