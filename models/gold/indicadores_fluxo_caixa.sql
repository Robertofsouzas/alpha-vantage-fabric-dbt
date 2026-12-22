with base as (
    select f.*,
        f.fluxo_caixa_operacional - abs(coalesce(f.capex, 0)) as fluxo_caixa_livre,
        r.receita_total
    from {{ ref('fato_fluxo_caixa') }} f
    left join {{ ref('fato_resultado') }} r
      on r.empresa = f.empresa and r.tipo_periodo = f.tipo_periodo
     and r.data_fim_periodo = f.data_fim_periodo
)
select
    sk_fato, sk_empresa, sk_tempo, empresa, tipo_periodo, data_fim_periodo, moeda,
    year(data_fim_periodo) as ano,
    datepart(quarter, data_fim_periodo) as trimestre,
    fluxo_caixa_operacional as fco,
    capex,
    fluxo_caixa_livre as fcf,
    lucro_liquido,
    receita_total,
    {{ razao('fluxo_caixa_operacional','lucro_liquido') }} as conversao_caixa,
    {{ razao('fluxo_caixa_livre','receita_total') }} as margem_fcf,
    {{ razao('abs(capex)','receita_total') }} as intensidade_capex,
    abs(dividendos_pagos_total) as dividendos_pagos,
    {{ razao('abs(dividendos_pagos_total)','lucro_liquido') }} as payout,
    {{ razao('abs(dividendos_pagos_total)','fluxo_caixa_livre') }} as dividendos_sobre_fcf,
    fluxo_caixa_investimento,
    fluxo_caixa_financiamento,
    variacao_caixa_equivalentes,
    processado_em
from base
