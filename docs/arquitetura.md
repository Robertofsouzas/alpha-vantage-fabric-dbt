# Arquitetura

Alpha Vantage API -> bronze (JSON cru imutável, lh_av) -> silver (Delta
padronizado, lh_silver) -> dbt (staging, dimensões, fatos e indicadores)
-> gold (wh_av) -> modelo semântico Power BI (próxima etapa).

- Controle de carga e quota: wh_controle.dbo.controle_carga, teto seguro
  de 20 chamadas/dia; a API retorna erros com HTTP 200, então o conteúdo
  é validado antes de gravar a bronze.
- Empresas: PBR, VALE, JBS, SUZ, ABEV, ITUB, BBD, NU, GGB, UGP.
- Bancos (ITUB, BBD, NU) têm leitura separada: liquidez não é comparável
  à indústria; ROE continua válido.
- Moeda varia por empresa e histórico (PBR/JBS mista): razões são
  comparáveis; valores absolutos exigem leitura por moeda.
- dbt modela a estrutura dimensional; o Power BI modelará medidas DAX.
