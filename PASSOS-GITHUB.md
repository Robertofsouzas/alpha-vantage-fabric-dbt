# Passos para criar o repositório e subir (Roberto, no Windows)

Nome sugerido: alpha-vantage-fundamentos-fabric-dbt

1. No GitHub, clique em New repository, nome
   alpha-vantage-fundamentos-fabric-dbt, público, SEM README/.gitignore
   (já vão no pacote). Create repository.
2. Baixe e extraia o zip numa pasta, por exemplo
   C:\workspace-Projetos\alpha-vantage-fundamentos-fabric-dbt
3. Abra o Git Bash nessa pasta (botão direito -> Git Bash Here).
4. Rode um comando por vez:
   git init -b main
   git add .
   git commit -m "feat: projeto dbt fundamentos Alpha Vantage no Fabric"
   git remote add origin https://github.com/Robertofsouzas/alpha-vantage-fundamentos-fabric-dbt.git
   git push -u origin main
5. Se pedir login, use o navegador/credencial que o Git já guarda.
   Nunca cole token no chat.
6. Me avise quando subir: conectamos o dbt job no Fabric feature
   (vai precisar de um PAT clássico criado por você no GitHub e colado
   direto no portal do Fabric, nunca aqui).

Se der erro de remote já existente: git remote remove origin e repita o
passo do remote add. Se der erro de branch: confirme que está na main
com git branch.
