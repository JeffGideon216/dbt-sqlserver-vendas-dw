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
│   ├── staging/             # Bronze: 11 views limpas + sources.yml
│   ├── intermediate/        # Silver: 4 views com cruzamentos e regras
│   └── marts/               # Gold: 4 dimensões + 1 fato + schema.yml
├── tests/                   # Testes customizados de qualidade
├── macros/                  # Funções SQL reutilizáveis
└── seeds/                   # Tabelas auxiliares estáticas
```

---

## O que foi construído até aqui (Bronze, Silver e Gold)

1. **Ambiente isolado no WSL2**: Python `3.12` (`.venv`), `dbt-core 1.12.8`, `dbt-sqlserver 1.12.3` e driver `mssql-python`.
2. **Conexão WSL → SQL Server (Windows)**: habilitação do protocolo **TCP/IP (porta 1433)**, liberação no **Firewall do Windows** e criação do login SQL `dbt_dev` com permissão no `PinskiDatabase`.
3. **Camada Bronze (`models/staging/`)**: 11 views materializadas no schema `poc_analytics` (`TRY_CAST`, `DECIMAL(18,2)`, `TRIM()`, `snake_case` e `stg_d_calendario` com `mes_abreviado`, `is_passado` e `is_feriado`).
4. **Camada Silver (`models/intermediate/`)**: 4 views de enriquecimento e regras de negócio (`int_clientes_enriquecidos`, `int_produtos_enriquecidos`, `int_vendedores_enriquecidos` e `int_vendas_itens` com cálculo de `valor_total_item`, `custo_total_item` e `margem_bruta_item`).
5. **Camada Gold (`models/marts/`)**: modelo dimensional Star Schema (`dim_cliente`, `dim_produto`, `dim_vendedor`, `dim_calendario` e `fct_vendas`) com testes de qualidade (`unique`, `not_null`, `relationships`) em `schema.yml`.

---

## O que descobri e aprendi na prática

- **Infraestrutura real importa**: antes de escrever a primeira linha de SQL no dbt, foi preciso diagnosticar driver ODBC no Linux/WSL, porta TCP/IP fechada no SQL Server, regra de firewall e autenticação mista (SQL Server vs Windows Authentication).
- **Por que usar dbt em vez de fazer tudo no Power BI**: transformar tipos, limpar textos e criar flags de calendário no SQL Server deixa o modelo do Power BI mais leve, padroniza as regras de negócio em um único lugar e prepara o terreno para orquestração (como no dbt Cloud).
- **IA como suporte, não como substituta**: usei IA como apoio para acelerar diagnósticos e tirar dúvidas, mas o entendimento do domínio de negócio, a validação dos dados no SSMS, a escrita e revisão dos modelos e a autonomia no terminal continuam sendo responsabilidade do profissional.

---

## Análises de Negócio (`analyses/` e `notebooks/`)

Além das camadas de modelagem, o projeto conta com consultas analíticas em `analyses/` (que não são materializadas no SQL Server) e um notebook executivo em `notebooks/analises_negocio.ipynb` para visualização em Python:

- **Cohort (`analise_cohort_retencao.sql`)**: mede a retenção mensal dos clientes a partir do mês da primeira compra.  
  *Solução de negócio:* identificar em qual mês ocorre a maior queda de recompra para atuar com campanhas de retenção antes da perda do cliente.
- **RFV (`analise_rfv.sql`)**: segmenta a base por Recência, Frequência e Valor (`Campeões`, `Clientes Leais`, `Novos / Promissores`, `Em Risco`, `Hibernando / Perdidos`).  
  *Solução de negócio:* direcionar ações comerciais distintas — fidelizar *Campeões*, reativar clientes *Em Risco* e evitar gasto excessivo em *Hibernando*.
- **LTV (`analise_ltv.sql`)**: calcula receita bruta acumulada, margem bruta, ticket médio e tempo de relacionamento por cliente.  
  *Solução de negócio:* priorizar atendimento e condições comerciais para os clientes de maior margem acumulada e potencial de longo prazo.

---

## Próximos Passos

- [x] Criar a camada **Bronze (`models/staging/`)** com as 11 views limpas.
- [x] Criar a camada **Silver (`models/intermediate/`)** com os cruzamentos de vendas, itens, clientes, produtos e vendedores.
- [x] Criar a camada **Gold (`models/marts/`)** com `dim_cliente`, `dim_produto`, `dim_vendedor`, `dim_calendario`, `fct_vendas` e testes no `schema.yml`.
- [ ] Conectar o Power BI nas tabelas da camada Gold (`poc_analytics`).
