{{ config(materialized='view') }}

with source_clientes as (
    select * from {{ source('bronze_vendas', 'raw_clientes') }}
)

select
    id_cliente,
    upper(nome) as nome_cliente,
    upper(uf) as estado
from source_clientes