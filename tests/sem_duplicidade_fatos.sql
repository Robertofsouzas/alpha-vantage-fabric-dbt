select empresa, tipo_periodo, data_fim_periodo, count(*) as qtd
from {{ ref('fato_resultado') }}
group by empresa, tipo_periodo, data_fim_periodo
having count(*) > 1
union all
select empresa, tipo_periodo, data_fim_periodo, count(*) as qtd
from {{ ref('fato_balanco') }}
group by empresa, tipo_periodo, data_fim_periodo
having count(*) > 1
