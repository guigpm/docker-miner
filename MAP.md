# Mapa do Pearl Miner

## Inicialização e parada no host

1. [ligar_miner.sh](ligar_miner.sh) recebe o algoritmo e a versão do Fl4shMiner nessa ordem. Os padrões na árvore de trabalho são `QUAN` e `latest`. O script define as variáveis usadas pelos perfis, aplica ajustes da RTX 4090, remove o contêiner `pearl-miner` e constrói a imagem `pearl-multiminerador` a partir de `~/pearl-miner`.
2. O script carrega as funções de [miners/](miners/), chama o perfil escolhido e acompanha os logs do contêiner com `docker logs -f`. As funções definem os argumentos do binário, os parâmetros específicos de GPU quando aplicáveis e as opções de `docker run`.
3. [desligar_miner.sh](desligar_miner.sh) para `pearl-miner`, remove as travas de clock e restaura o limite de potência padrão. A opção `--docker-prune` executa a limpeza de recursos Docker não utilizados no host.

## Perfis e execução

| Perfil | Caminho de execução |
| --- | --- |
| Fl4shMiner | [Perfil do host](miners/fl4shminer.sh) seleciona `CPAY`, `NOID`, `QUAN` ou `PRL` e passa versão, algoritmo, carteira e nome do worker ao [script do contêiner](.docker/run/fl4shminer.sh). O script chama o [download](.docker/downloads/fl4shminer.sh), que resolve `latest` e cria o link `fl4shminer_latest`. |
| OggMiner | [Perfil do host](miners/oggminer.sh) passa versão, carteira e worker ao [script do contêiner](.docker/run/oggminer.sh), que chama o [download](.docker/downloads/oggminer.sh). |
| SRBMiner-Multi | [Perfil do host](miners/srbminer.sh) define os comandos para PRL, RVN, OGG e listagem de dispositivos. O [script de download](.docker/downloads/srbminer.sh) inclui funções para as distribuições padrão e customizada. |
| Alpha-Miner, Cryptix-Miner e GMiner | Os perfis de [Alpha-Miner](miners/alphaminer.sh), [Cryptix-Miner](miners/cryptixminer.sh) e [GMiner](miners/gminer.sh) montam o comando do contêiner. O Alpha-Miner também tem um fluxo com imagem externa. |
| HiveOS | [Perfil do host](miners/hiveos.sh) define a execução em uma imagem externa. |
| WildRig Multi | O [script de download](.docker/downloads/wildrig-multi.sh) está na imagem, sem perfil correspondente em `miners/`. |

## Imagem, CI e documentação

- O [Dockerfile](Dockerfile) parte do Ubuntu 24.04, inclui as dependências dos mineradores e copia [.docker/downloads/](.docker/downloads/) e [.docker/run/](.docker/run/) para `/miners/downloads` e `/miners/run`. O diretório de trabalho é `/miners` e o usuário de execução é `miners`.
- O [workflow do GitHub Actions](.github/workflows/docker-image.yml) constrói a imagem em pushes e pull requests para `master`.
- O [readme.md](readme.md) é o guia de requisitos e uso. Consulte a [memória](MEMORY.md) para o estado confirmado e o [TODO.md](TODO.md) para as pendências.
