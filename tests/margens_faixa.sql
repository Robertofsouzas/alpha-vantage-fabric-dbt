-- Margens fora de faixa indicam problema de leitura ou moeda.
-- Bancos (BBD, ITUB, NU): margem bruta/operacional/EBITDA nao tem o mesmo
-- significado economico (receita financeira, provisao), entao ficam fora
-- dessas checagens; a margem liquida continua valendo para todos.
-- EBITDA pode passar de -2 em trimestre de impairment/baixa
-- (ex.: SUZ 2020, -2,65), por isso a faixa dele e [-5, 5].
select * from {{ ref('indicadores_resultado') }}
where (empresa not in ('BBD', 'ITUB', 'NU')
       and margem_bruta not between -2 and 2)
   or (empresa not in ('BBD', 'ITUB', 'NU')
       and margem_operacional not between -2 and 2)
   or margem_liquida not between -2 and 2
   or (empresa not in ('BBD', 'ITUB', 'NU')
       and margem_ebitda not between -5 and 5)
