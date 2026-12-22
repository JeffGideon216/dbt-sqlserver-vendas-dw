with source as (
    select
        id,
        data,
        nfe,
        nf_desconto,
        valor_bruto,
        valor_venda,
        cliente_id
    from {{ source('pinski_raw', 'Vendas') }}
),

renamed as (
    select
        id as vendas_id,
        data as data_venda,
        trim(nfe) as nfe,
        cast(nf_desconto as decimal(18, 2)) as nf_desconto,
        cast(valor_bruto as decimal(18, 2)) as valor_bruto,
        cast(valor_venda as decimal(18, 2)) as valor_venda,
        cliente_id
    from source
)

select * from renamed
