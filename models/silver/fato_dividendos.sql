select
    {{ chave_surrogate(['s.empresa','convert(varchar(10), s.data_ex_dividendo, 23)','convert(varchar(30), s.valor_por_acao)']) }} as sk_fato,
e.sk_empresa,
t.sk_tempo,
s.empresa,
s.tipo_periodo,
s.data_ex_dividendo,
s.moeda,
s.valor_por_acao,
s.data_declaracao,
s.data_registro,
s.data_pagamento,
s.arquivo_bronze,
s.processado_em
from {{ ref('stg_dividendos') }} s
inner join {{ ref('dim_empresa') }} e on e.empresa = s.empresa
inner join {{ ref('dim_tempo') }} t on t.data_fim_periodo = s.data_ex_dividendo
