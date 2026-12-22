select
        upper(trim(empresa)) as empresa,
        lower(trim(tipo_periodo)) as tipo_periodo,
        cast(data_fim_periodo as date) as data_ex_dividendo,
        upper(trim(moeda)) as moeda,
        cast(valor_por_acao as decimal(20,6)) as valor_por_acao,
        cast(nullif(data_declaracao, 'None') as date) as data_declaracao,
        cast(nullif(data_registro, 'None') as date) as data_registro,
        cast(nullif(data_pagamento, 'None') as date) as data_pagamento,
        arquivo_bronze,
        processado_em
    from {{ source('lh_silver', 'fundamentos_dividendos') }}
