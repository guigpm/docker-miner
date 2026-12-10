# Memória de trabalho do Pearl Miner

## Estado confirmado em 10/12/2026

- O [AGENTS.md](AGENTS.md) orienta o uso da memória, do mapa e da lista de pendências. Atualize também o [readme.md](readme.md) quando uma mudança afetar os requisitos, a instalação, a configuração ou o uso.
- O fluxo ativo usa Fl4shMiner. Na árvore de trabalho, [ligar_miner.sh](ligar_miner.sh) aceita algoritmo e versão, com padrões `QUAN` e `latest`. O modo `PRL` usa o pool brasileiro e tem o endereço dos EUA comentado como alternativa em [.docker/run/fl4shminer.sh](.docker/run/fl4shminer.sh). Essas duas alterações locais já existiam antes da criação desta memória.
- O [MAP.md](MAP.md) descreve os caminhos entre o host, os perfis, a imagem e o pipeline. O [TODO.md](TODO.md) reúne as pendências encontradas nos scripts e no guia de uso.

## Decisões e verificações

- **10/12/2026** — Criados os três documentos de trabalho. O mapa geral concentra o fluxo de ponta a ponta e aponta para os scripts de cada perfil.
- **10/12/2026** — `bash -n` passou nos 18 scripts Bash. A verificação foi estática. A construção da imagem, o download dos mineradores e a execução com GPU ficam sem validação nesta rodada.
