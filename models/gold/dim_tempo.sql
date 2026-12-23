with datas as (
    select data_fim_periodo from {{ ref('stg_resultado') }}
    union
    select data_fim_periodo from {{ ref('stg_balanco') }}
    union
    select data_fim_periodo from {{ ref('stg_fluxo_caixa') }}
    union
    select data_ex_dividendo from {{ ref('stg_dividendos') }}
)
select
    {{ chave_surrogate(['convert(varchar(10), data_fim_periodo, 23)']) }} as sk_tempo,
    data_fim_periodo,
    year(data_fim_periodo) as ano,
    datepart(quarter, data_fim_periodo) as trimestre,
    month(data_fim_periodo) as mes,
    concat(year(data_fim_periodo), '-Q', datepart(quarter, data_fim_periodo)) as ano_trimestre
from datas
