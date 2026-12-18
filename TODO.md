# Pendências do Pearl Miner

- [x] Atualizar os exemplos de uso do [readme.md](readme.md) com a chamada de `ligar_miner.sh`, os argumentos e a distinção entre o WildRig Multi e os perfis de execução.
- [ ] Revisar os comentários `TODO: Download local` em [ligar_miner.sh](ligar_miner.sh). Confirmar quais ainda se aplicam a SRBMiner-Multi, Cryptix-Miner, Fl4shMiner, GMiner e Alpha-Miner, pois já existem scripts de download em [.docker/downloads/](.docker/downloads/) e alguns perfis usam caminhos diferentes.
- [ ] Confirmar o primeiro uso de [ligar_miner.sh](ligar_miner.sh) em um host com GPU e sem o contêiner `pearl-miner`. O script consulta o Docker antes de tentar remover o contêiner.
- [x] Validar a execução do Fl4shMiner em GPU NVIDIA e confirmar a conexão do modo `PRL` ao pool configurado no [script de execução](.docker/run/fl4shminer.sh). O usuário confirmou uma share aceita na RTX 4090.
- [ ] Validar em execução os dois modos de seleção de versão, uma versão explícita e `latest`, entre [ligar_miner.sh](ligar_miner.sh) e o [script de download](.docker/downloads/fl4shminer.sh).
- [x] O `build.sh` passou a usar o envio em blocos de 512 MiB automaticamente quando o `regctl` está instalado, mantendo `HARBOR_UPLOAD_CHUNK_BYTES` opcional para sobrescrever o bloco e o `docker push` como fallback avisado sem `regctl`. Validado com `bash -n`, com simulações e com a execução real do `./build.sh` no host, já com o progresso por camada via `regctl image copy` a partir de layout OCI extraído do `docker image save`.
