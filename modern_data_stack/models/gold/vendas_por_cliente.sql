{{ config(materialized='table') }}

with vendas as (
    select * from {{ ref('stg_vendas') }}
),
clientes as (
    select * from {{ ref('stg_clientes') }}
)

select
    v.id_venda,
    v.data_venda,
    c.nome_cliente,
    c.estado,
    v.nome_produto,
    v.valor_total_bruto
from vendas v
left join clientes c on v.id_cliente = c.id_cliente