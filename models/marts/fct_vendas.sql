select
    item_venda_id,
    vendas_id,
    data_venda,
    nfe,
    cliente_id,
    produto_id,
    item_quantidade,
    valor_unitario,
    valor_total_item,
    custo_total_item,
    margem_bruta_item,
    nf_desconto
from {{ ref('int_vendas_itens') }}
