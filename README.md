# Modern Data Stack com dbt & BigQuery

Este projeto demonstra a implementação de um pipeline ELT seguindo a arquitetura Medalhão (Bronze, Silver, Gold).

## Tecnologias Utilizadas
- **Google BigQuery**: Data Warehouse.
- **dbt (Data Build Tool)**: Transformação de dados e modelagem.
- **SQL**: Lógica de negócio.
- **Python**: Ambiente e gerenciamento.

## Estrutura de Camadas
- **Bronze**: Dados brutos carregados via SQL/Source.
- **Silver**: Limpeza, renomeação e tipagem dos dados (Views).
- **Gold**: Modelos prontos para negócio com joins e agregações (Tabelas).

## Como rodar o projeto
1. Clone o repositório.
2. Configure seu `profiles.yml` para BigQuery.
3. Execute `dbt run`.

## Autor

David Odorico
[LinkedIn](https://www.linkedin.com/in/odoricodavid/)
