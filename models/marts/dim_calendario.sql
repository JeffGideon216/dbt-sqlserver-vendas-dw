select
    data_calendario,
    ano,
    mes,
    nome_mes,
    mes_abreviado,
    ano_mes,
    trimestre,
    dia_semana,
    nome_dia_semana,
    ano_mes_ordem,
    is_passado,
    is_feriado
from {{ ref('stg_d_calendario') }}
