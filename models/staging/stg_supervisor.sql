with source as (
    select
        id,
        descricao,
        gerente_id,
        gerente_descricao
    from {{ source('pinski_raw', 'Supervisor') }}
),

renamed as (
    select
        id as supervisor_id,
        trim(descricao) as nome_supervisor,
        gerente_id,
        trim(gerente_descricao) as nome_gerente
    from source
)

select * from renamed
