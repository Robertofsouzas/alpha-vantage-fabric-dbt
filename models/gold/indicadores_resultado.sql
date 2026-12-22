with base as (
    select *,
        lag(receita_total, 1) over w as receita_lag1,
        lag(receita_total, 4) over w as receita_lag4,
        lag(lucro_liquido, 1) over w as lucro_lag1,
        lag(lucro_liquido, 4) over w as lucro_lag4
    from {{ ref('fato_resultado') }}
    window w as (partition by empresa, tipo_periodo order by data_fim_periodo)
), calc as (
    select *,
        case when tipo_periodo = 'anual' then receita_lag1 else receita_lag4 end as receita_base,
        case when tipo_periodo = 'anual' then lucro_lag1 else lucro_lag4 end as lucro_base
    from base
)
select
    sk_fato, sk_empresa, sk_tempo, empresa, tipo_periodo, data_fim_periodo, moeda,
    year(data_fim_periodo) as ano,
    datepart(quarter, data_fim_periodo) as trimestre,
    receita_total, lucro_bruto, lucro_operacional, ebitda, lucro_liquido,
    {{ razao('lucro_bruto','receita_total') }} as margem_bruta,
    {{ razao('lucro_operacional','receita_total') }} as margem_operacional,
    {{ razao('lucro_liquido','receita_total') }} as margem_liquida,
    {{ razao('ebitda','receita_total') }} as margem_ebitda,
    case when receita_base is not null and receita_base <> 0
         then try_cast(cast(receita_total - receita_base as float) / cast(abs(receita_base) as float) as decimal(18,6)) end as crescimento_receita_yoy,
    case when lucro_base is not null and lucro_base <> 0
         then try_cast(cast(lucro_liquido - lucro_base as float) / cast(abs(lucro_base) as float) as decimal(18,6)) end as crescimento_lucro_yoy,
    {{ razao('lucro_operacional','lucro_liquido') }} as qualidade_lucro,
    {{ razao('imposto_renda','lucro_antes_impostos') }} as taxa_efetiva_imposto,
    processado_em
from calc
