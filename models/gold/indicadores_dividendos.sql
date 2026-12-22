with eventos as (
    select empresa, moeda, year(data_ex_dividendo) as ano,
        count(*) as qtd_eventos,
        sum(valor_por_acao) as valor_por_acao_ano,
        avg(valor_por_acao) as valor_medio_evento,
        max(data_ex_dividendo) as ultima_data_ex
    from {{ ref('fato_dividendos') }}
    group by empresa, moeda, year(data_ex_dividendo)
), fluxo_anual as (
    select empresa, year(data_fim_periodo) as ano,
        abs(dividendos_pagos_total) as dividendos_pagos_total,
        lucro_liquido,
        fluxo_caixa_operacional - abs(coalesce(capex, 0)) as fcf
    from {{ ref('fato_fluxo_caixa') }}
    where tipo_periodo = 'anual'
)
select
    {{ chave_surrogate(['e.empresa','convert(varchar(4), e.ano)']) }} as sk_fato,
    e.empresa, e.ano, e.moeda, e.qtd_eventos,
    e.valor_por_acao_ano, e.valor_medio_evento, e.ultima_data_ex,
    f.dividendos_pagos_total,
    {{ razao('f.dividendos_pagos_total','f.lucro_liquido') }} as payout,
    {{ razao('f.dividendos_pagos_total','f.fcf') }} as dividendos_sobre_fcf,
    cast(null as decimal(18,6)) as dividend_yield,
    'sem preco da acao na base: yield nao calculado' as nota_yield
from eventos e
left join fluxo_anual f on f.empresa = e.empresa and f.ano = e.ano
