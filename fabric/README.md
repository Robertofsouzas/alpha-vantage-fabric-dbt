# Estrutura Fabric (workspace ws_av_feature)

environment/vl_av
00-controle/armazenamento/wh_controle
01-bronze/{armazenamento/lh_av, processamento/nb_bronze_validacao, pipeline/pl_bronze}
02-silver/{armazenamento/lh_silver, processamento/nb_silver_fundamentos, pipeline/pl_silver}
03-gold/{armazenamento/wh_av, processamento/nb_gold_indicadores, pipeline/pl_gold}
04-utilitarios/processamento/{nb_setup_controle, nb_verificacao_carga}

O item dbt job será criado em 03-gold/processamento conectado a este
repositório. Nenhum segredo fica no Git: a chave da API vive só na
biblioteca de variáveis do Fabric.
