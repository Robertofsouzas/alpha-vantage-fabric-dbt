with lucro as (
    select empresa, tipo_periodo, data_fim_periodo, lucro_liquido,
        count(lucro_liquido) over w as qtd_12m,
        sum(lucro_liquido) over w as soma_12m
    from {{ ref('fato_resultado') }}
    window w as (partition by empresa, tipo_periodo order by data_fim_periodo rows between 3 preceding and current row)
), base as (
    select b.*, e.tipo_empresa, l.lucro_liquido,
        case when b.tipo_periodo = 'anual' then l.lucro_liquido
             when l.qtd_12m = 4 then l.soma_12m end as lucro_liquido_12m,
        coalesce(b.divida_total_curto_longo,
                 coalesce(b.divida_curto_prazo,0) + coalesce(b.divida_longo_prazo,0)) as divida_total_calc,
        coalesce(b.caixa_aplicacoes_curto_prazo, b.caixa_equivalentes) as caixa_aplicacoes_calc
    from {{ ref('fato_balanco') }} b
    inner join {{ ref('dim_empresa') }} e on e.sk_empresa = b.sk_empresa
    left join lucro l
      on l.empresa = b.empresa and l.tipo_periodo = b.tipo_periodo
     and l.data_fim_periodo = b.data_fim_periodo
)
select
    sk_fato, sk_empresa, sk_tempo, empresa, tipo_periodo, data_fim_periodo, moeda,
    year(data_fim_periodo) as ano,
    datepart(quarter, data_fim_periodo) as trimestre,
    tipo_empresa,
    ativo_total, ativo_circulante, caixa_equivalentes,
    caixa_aplicacoes_calc as caixa_aplicacoes, estoque,
    passivo_total, passivo_circulante, patrimonio_liquido,
    divida_curto_prazo, divida_longo_prazo,
    divida_total_calc as divida_total,
    divida_total_calc - coalesce(caixa_aplicacoes_calc,0) as divida_liquida,
    {{ razao('ativo_circulante','passivo_circulante') }} as liquidez_corrente,
    case when passivo_circulante is not null and passivo_circulante <> 0
         then try_cast(cast(ativo_circulante - coalesce(estoque,0) as float) / cast(passivo_circulante as float) as decimal(18,6)) end as liquidez_seca,
    {{ razao('caixa_aplicacoes_calc','passivo_circulante') }} as liquidez_imediata,
    {{ razao('passivo_total','ativo_total') }} as endividamento_geral,
    {{ razao('passivo_total','patrimonio_liquido') }} as participacao_capital_terceiros,
    {{ razao('divida_total_calc','patrimonio_liquido') }} as divida_sobre_pl,
    {{ razao('divida_total_calc - coalesce(caixa_aplicacoes_calc,0)','patrimonio_liquido') }} as divida_liquida_sobre_pl,
    {{ razao('ativo_nao_circulante','patrimonio_liquido') }} as imobilizacao_pl,
    lucro_liquido, lucro_liquido_12m,
    {{ razao('lucro_liquido_12m','patrimonio_liquido') }} as roe,
    {{ razao('lucro_liquido_12m','ativo_total') }} as roa,
    processado_em
from base
