# Memória de trabalho do Pearl Miner

## Estado confirmado em 10/12/2026

- O [AGENTS.md](AGENTS.md) orienta o uso da memória, do mapa e da lista de pendências. Atualize também o [readme.md](readme.md) quando uma mudança afetar os requisitos, a instalação, a configuração ou o uso.
- O fluxo ativo usa Fl4shMiner. [ligar_miner.sh](ligar_miner.sh) aceita algoritmo e versão, com padrões `QUAN` e `latest`. O modo `PRL` usa o pool brasileiro e tem o endereço dos EUA comentado como alternativa em [.docker/run/fl4shminer.sh](.docker/run/fl4shminer.sh). O argumento de versão e a configuração do pool já existiam na árvore de trabalho antes da integração com o Harbor.
- [build.sh](build.sh) cria as tags local e do Harbor no mesmo build e envia a segunda. [ligar_miner.sh](ligar_miner.sh) prioriza a imagem do Harbor e recorre à tag local quando o download falha.
- O [MAP.md](MAP.md) descreve os caminhos entre o host, os perfis, a imagem e o pipeline. O [TODO.md](TODO.md) reúne as pendências encontradas nos scripts e no guia de uso.

## Decisões e verificações

- **10/12/2026** — Criados os três documentos de trabalho. O mapa geral concentra o fluxo de ponta a ponta e aponta para os scripts de cada perfil.
- **10/12/2026** — Na revisão inicial, `bash -n` passou nos 18 scripts Bash. A verificação dessa rodada foi estática.
- **10/12/2026** — O build Docker concluiu e a mesma imagem foi verificada com as duas tags no Docker local. O `docker push` recebeu HTTP 413 no envio da camada principal. Testes com Docker e NVIDIA simulados validaram a seleção da imagem remota, o fallback local e a interrupção antes de alterar a GPU ou remover o contêiner quando as duas opções estão indisponíveis.
- **10/12/2026** — A publicação em blocos de 512 MiB concluiu. `docker buildx imagetools inspect` confirmou que `latest` no Harbor aponta para o mesmo digest da imagem local, `sha256:00b1fb0c4377db84a2c19200b844acb19bb3bfc945c073c7d5fe0983886c91f0`. O workflow usa o mesmo tamanho de bloco e requer os segredos `HARBOR_USERNAME` e `HARBOR_PASSWORD`. A execução do pipeline no GitHub Actions segue pendente.
- **10/12/2026** — O usuário executou `build.sh` e `ligar_miner.sh` com sucesso. A captura confirma o Fl4shMiner 1.6.5 minerando PearlHash na RTX 4090, conectado ao pool brasileiro de PRL e com uma share aceita.
