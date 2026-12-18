# Alpha Vantage — Fundamentos no Microsoft Fabric com dbt

Projeto de engenharia de dados: fundamentos contábeis de 10 empresas
brasileiras listadas nos EUA (ADRs), da API Alpha Vantage ao modelo
dimensional, usando arquitetura medalhão no Microsoft Fabric e dbt.

## O que tem aqui

- `models/staging` — leitura tipada das tabelas silver
- `models/silver` — `dim_empresa`, `dim_tempo`, `fato_resultado`, `fato_balanco`
- `models/gold` — `indicadores_resultado` (margens, YoY) e
  `indicadores_balanco` (liquidez, endividamento, ROE/ROA)
- `seeds/empresas.csv` — cadastro das 10 empresas
- `tests` — testes de qualidade (duplicidade, faixa de margens)
- `docs/arquitetura.md` — desenho e decisões
- `fabric/README.md` — árvore do workspace Fabric

## Como roda

No Fabric, um dbt job conectado a este repositório executa `dbt build`
contra o warehouse gold (`wh_av`), lendo as tabelas silver do lakehouse.
Requisito do Fabric: `dbt_project.yml` na raiz do repositório.

Localmente (opcional): copie `profiles.yml.example` para `profiles.yml`,
ajuste o endpoint e rode `dbt build`. Nunca commite `profiles.yml`.

## Decisões que valem entrevista

- Controle de carga com reserva de quota antes da chamada: a API gratuita
  tem limite diário e retorna erro com HTTP 200, então validamos o
  conteúdo antes de gravar a bronze.
- Banco não se compara com indústria: liquidez separada por tipo de
  empresa; ROE comparável.
- dbt modela a estrutura dimensional; o Power BI modelará as medidas.
