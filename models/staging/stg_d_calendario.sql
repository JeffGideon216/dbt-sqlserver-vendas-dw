with source as (
    select
        data,
        ano,
        mes,
        nome_mes,
        ano_mes,
        trimestre,
        dia_semana,
        nome_dia_semana,
        ano_mes_ordem
    from {{ source('pinski_raw', 'dCalendario') }}
),

renamed as (
    select
        data as data_calendario,
        ano,
        mes,
        trim(nome_mes) as nome_mes,
        lower(left(trim(nome_mes), 3)) as mes_abreviado,
        trim(ano_mes) as ano_mes,
        trimestre,
        dia_semana,
        trim(nome_dia_semana) as nome_dia_semana,
        ano_mes_ordem,
        case
            when data < cast(getdate() as date) then cast(1 as bit)
            else cast(0 as bit)
        end as is_passado,
        case
            when right('0' + cast(month(data) as varchar(2)), 2) + '-' + right('0' + cast(day(data) as varchar(2)), 2) in (
                '01-01', -- Confraternização Universal
                '04-21', -- Tiradentes
                '05-01', -- Dia do Trabalho
                '09-07', -- Independência do Brasil
                '10-12', -- Nossa Senhora Aparecida
                '11-02', -- Finados
                '11-15', -- Proclamação da República
                '11-20', -- Consciência Negra
                '12-25'  -- Natal
            ) then cast(1 as bit)
            else cast(0 as bit)
        end as is_feriado
    from source
)

select * from renamed
