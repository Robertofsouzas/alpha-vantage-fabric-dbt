select
    {{ chave_surrogate(['ticker']) }} as sk_empresa,
    ticker as empresa,
    nome_empresa,
    setor,
    tipo_empresa,
    moeda_principal
from {{ ref('empresas') }}
