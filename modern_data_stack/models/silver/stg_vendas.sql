{{ config(materialized='view') }}

with source_vendas as (
    select * from {{ source('bronze_vendas', 'raw_vendas') }}
)

select
    id_venda,
    cast(data_venda as date) as data_venda,
    id_cliente,
    lower(produto) as nome_produto,
    cast(preco as numeric) as valor_unitario,
    qtd as quantidade,
    (preco * qtd) as valor_total_bruto
from source_vendas