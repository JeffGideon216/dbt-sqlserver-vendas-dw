# Analytics DW — dbt Core + SQL Server (Arquitetura Medallion)

Projeto prático de **Analytics Engineering** construído com **dbt Core** conectado ao **SQL Server (`PinskiDatabase`)**, aplicando a arquitetura **Medallion (Bronze, Silver e Gold)** para estruturar dados de vendas e preparar a camada analítica para consumo no **Power BI** (Star Schema).

> **Autor:** Jefferson da Silva Araújo — Analista de Dados | Logística e Supply Chain | Analytics Engineering  
> [LinkedIn](https://linkedin.com/in/jefferson-analise-dados) • [GitHub](https://github.com/JeffGideon216) • [Portfólio Power BI](https://bit.ly/4cDSp4x)

---

## Arquitetura do Projeto

```mermaid
flowchart LR
    A["SQL Server (dbo)\n11 Tabelas Brutas"] --> B["Bronze (staging/)\n11 Views Limpas e Tipadas"]
    B --> C["Silver (intermediate/)\nCruzamentos e Regras"]
    C --> D["Gold (marts/)\nDimensões e Fato (Star Schema)"]
    D --> E["Power BI\nDashboards e DAX mais leves"]
```

### Estrutura de Pastas

```text
analytics_dw/
├── dbt_project.yml          # Configuração das camadas (staging=view, marts=table)
├── models/
│   ├── staging/             # Bronze: 1 view por tabela bruta + sources.yml
│   ├── intermediate/        # Silver: cruzamentos intermediários (próxima etapa)
│   └── marts/               # Gold: dimensões e fato (próxima etapa)
├── tests/                   # Testes customizados de qualidade
├── macros/                  # Funções SQL reutilizáveis
└── seeds/                   # Tabelas auxiliares estáticas
```

---

## O que foi construído até aqui (Fase 1 — Ambiente e Bronze)

1. **Ambiente isolado no WSL2**: Python `3.12` (`.venv`), `dbt-core 1.12.8`, `dbt-sqlserver 1.12.3` e driver `mssql-python`.
2. **Conexão WSL → SQL Server (Windows)**: habilitação do protocolo **TCP/IP (porta 1433)**, liberação no **Firewall do Windows** e criação do login SQL `dbt_dev` com permissão no `PinskiDatabase`.
3. **Camada Bronze (`models/staging/`)**: 11 views materializadas no schema `poc_analytics`:
   - `stg_clientes_vendedores`: conversão de `cliente_id` e `vendedor_id` de `varchar` para `int` com `TRY_CAST` e filtro de nulos.
   - `stg_produto`, `stg_vendas`, `stg_itens_vendas`: conversão de colunas `money` para `decimal(18, 2)` e padronização para `snake_case`.
   - `stg_d_calendario`: criação de `mes_abreviado` (`jan`, `fev`, etc.), `is_passado` (`bit`) e `is_feriado` (feriados nacionais fixos), poupando colunas calculadas em DAX no Power BI.
   - `stg_cliente`, `stg_categoria_produto`, `stg_geografia`, `stg_regioes_brasil`, `stg_supervisor`, `stg_vendedor`: limpeza com `TRIM()`, `UPPER()` em `uf` e renomeação de colunas genéricas (`descricao`).

---

## O que descobri e aprendi na prática

- **Infraestrutura real importa**: antes de escrever a primeira linha de SQL no dbt, foi preciso diagnosticar driver ODBC no Linux/WSL, porta TCP/IP fechada no SQL Server, regra de firewall e autenticação mista (SQL Server vs Windows Authentication).
- **Por que usar dbt em vez de fazer tudo no Power BI**: transformar tipos, limpar textos e criar flags de calendário no SQL Server deixa o modelo do Power BI mais leve, padroniza as regras de negócio em um único lugar e prepara o terreno para orquestração (como no dbt Cloud).
- **IA como suporte, não como substituta**: usei IA como apoio para acelerar diagnósticos e tirar dúvidas, mas o entendimento do domínio de negócio, a validação dos dados no SSMS, a escrita e revisão dos modelos e a autonomia no terminal continuam sendo responsabilidade do profissional.

---

## Próximos Passos

- [ ] Criar a camada **Silver (`models/intermediate/`)** com os cruzamentos de vendas, itens, clientes e geografia.
- [ ] Criar a camada **Gold (`models/marts/`)** com `dim_cliente`, `dim_produto`, `dim_vendedor`, `dim_calendario` e `fct_vendas`.
- [ ] Adicionar testes de qualidade (`unique`, `not_null`, `relationships`) nos arquivos `schema.yml`.
