with source as (
    select
        id,
        cidade,
        uf,
        estado
    from {{ source('pinski_raw', 'Geografia') }}
),

renamed as (
    select
        id as geografia_id,
        trim(cidade) as cidade,
        upper(trim(uf)) as uf,
        trim(estado) as estado
    from source
)

select * from renamed
