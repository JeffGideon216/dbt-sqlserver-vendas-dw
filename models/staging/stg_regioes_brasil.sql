with source as (
    select
        UF,
        Regiao
    from {{ source('pinski_raw', 'RegioesBrasil') }}
),

renamed as (
    select
        upper(trim(UF)) as uf,
        trim(Regiao) as regiao
    from source
)

select * from renamed
