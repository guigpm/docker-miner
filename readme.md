# Docker Miner

Ferramenta para executar e gerenciar mineradores de criptomoedas em um ambiente
Dockerizado, com configuração de clocks da GPU e inicialização automática.

## Mineradores suportados

Os perfis de execução ficam em `miners/`. O script de inicialização usa o
Fl4shMiner por padrão. O repositório inclui configuração para:

- [**Alpha-Miner**](https://github.com/AlphaMine-Tech/alpha-miner);
- [**Cryptix-Miner**](https://github.com/cryptix-network/cryptix-miner);
- [**Fl4shminer**](https://github.com/Fl4sh9174/Fl4shMiner);
- [**GMiner**](https://github.com/develsoftware/GMinerRelease);
- [**OggMiner**](https://github.com/Oggchain/OggPoW-Miner);
- [**SRB-Miner Multi**](https://github.com/doktor83/SRBMiner-Multi).

O [WildRig Multi](https://github.com/andru-kun/wildrig-multi) tem um script de
download em `.docker/downloads/`.

Cada minerador deve ser usado com um algoritmo e uma carteira compatíveis com a
rede escolhida. Consulte a configuração do respectivo perfil antes de iniciar.

## Requisitos

- Docker Engine 24 ou superior;
- GPU NVIDIA compatível;
- NVIDIA Container Toolkit instalado e configurado;
- carteira e pool de mineração válidos.

O ambiente Docker utilizado no desenvolvimento e nos exemplos deste projeto é
baseado no Docker Engine **24.x**.

### Atenção!

Este projeto utiliza apenas o `Docker`, sem o uso do `Docker Compose`,
para facilitar o uso de comandos foi dado o nome de `pearl-miner` ao container gerado.

## Comportamento automático

Ao iniciar o serviço, o sistema:

1. tenta baixar `harbor.mattioli.dev.br/miner/pearl-multiminerador:latest`. Se o download falhar, usa `pearl-multiminerador:latest` do Docker local, quando disponível;
2. aplica as configurações de GPU e substitui o contêiner anterior, se existir;
3. inicia o contêiner em segundo plano. O perfil padrão baixa e executa a versão selecionada do Fl4shMiner;
4. acompanha os logs no terminal. O contêiner usa a política `unless-stopped`.

> **Importante:** os valores padrão de **GPU Clock** e **GPU Memory Clock**
> definidos neste projeto foram ajustados especificamente para uma **NVIDIA RTX
> 4090**. Não os utilize sem validação em outro modelo de GPU; ajuste-os de
> acordo com a sua placa, temperatura, consumo e estabilidade.

## Build e publicação

Autentique-se no Harbor com uma conta que tenha permissão para publicar no
projeto `miner` e execute o script:

```bash
docker login harbor.mattioli.dev.br
./build.sh
```

O script constrói `pearl-multiminerador:latest` no Docker local e publica a
mesma imagem em `harbor.mattioli.dev.br/miner/pearl-multiminerador:latest`.
Se o envio falhar, o script retorna erro e a tag local continua disponível.
Quando o `regctl` está instalado, o `build.sh` envia a imagem em blocos de
512 MiB automaticamente, exibindo no terminal o progresso do envio por camada.
A variável `HARBOR_UPLOAD_CHUNK_BYTES` é opcional e sobrescreve o tamanho do bloco.
Sem o `regctl`, o script avisa e usa o `docker push` comum.
O envio em blocos usa o login do Docker e precisa de espaço temporário para exportar a imagem.
Imagens armazenadas no formato OCI pelo Docker usam o `regctl image copy` com barras
de progresso; tar Docker clássico usa o `regctl image import`, sem barra.

No GitHub Actions, pushes para `master` publicam essa tag em blocos. Configure os segredos
`HARBOR_USERNAME` e `HARBOR_PASSWORD` para o workflow. Pull requests validam
somente o build.

## Uso

Se o projeto do Harbor for privado, execute `docker login harbor.mattioli.dev.br`
no host que vai executar o minerador, com uma conta que tenha permissão de leitura.

```bash
./ligar_miner.sh [algoritmo] [versão]
```

Os padrões são `QUAN` e `latest`. Por exemplo, `./ligar_miner.sh PRL` executa
o Fl4shMiner com o algoritmo `PRL`. O segundo argumento seleciona a versão do
binário do Fl4shMiner. O `ligar_miner.sh` dá preferência à tag `latest` do Harbor
e interrompe a inicialização se o download falhar e a imagem local estiver ausente.

Para selecionar outro minerador, ajuste a chamada de `docker_run_*` em
`ligar_miner.sh` de acordo com o perfil correspondente em `miners/`.

## Segurança e estabilidade

Monitore temperatura, consumo e estabilidade da GPU, e interrompa a execução
se houver sinais de superaquecimento ou instabilidade.
