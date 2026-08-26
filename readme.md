# Docker Miner

Ferramenta para executar e gerenciar mineradores de criptomoedas em um ambiente
Dockerizado, com configuração de clocks da GPU e inicialização automática.

## Mineradores suportados

O projeto suporta os mineradores configurados em `miners/` e selecionados pelas
variáveis de ambiente da aplicação. Atualmente, os perfis disponíveis são:

- [**Alpha-Miner**](https://github.com/AlphaMine-Tech/alpha-miner);
- [**Cryptix-Miner**](https://github.com/cryptix-network/cryptix-miner);
- [**Fl4shminer**](https://github.com/Fl4sh9174/Fl4shMiner);
- [**GMiner**](https://github.com/develsoftware/GMinerRelease);
- [**OggMiner**](https://github.com/Oggchain/OggPoW-Miner);
- [**SRB-Miner Multi**](https://github.com/doktor83/SRBMiner-Multi);
- [**Wildrid Multi**](https://github.com/andru-kun/wildrig-multi);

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

1. carrega as variáveis de ambiente e o perfil do minerador;
2. aplica as configurações de GPU definidas no projeto;
3. faz o download do minerador e da versão selecionada;
4. inicia o minerador selecionado;
5. reinicia o processo automaticamente caso ele seja encerrado;
6. mantém a execução em segundo plano.

> **Importante:** os valores padrão de **GPU Clock** e **GPU Memory Clock**
> definidos neste projeto foram ajustados especificamente para uma **NVIDIA RTX
> 4090**. Não os utilize sem validação em outro modelo de GPU; ajuste-os de
> acordo com a sua placa, temperatura, consumo e estabilidade.

## Uso

Iniciar o minerador em segundo plano:

```bash
sh ./liga_miner.sh
```

Para selecionar outro minerador:
  1. Comente a linha de execução atual em `liga_miner.sh`.
  2. Edite ou crie uma nova linha de comando em `liga_miner.sh`.

## Segurança e estabilidade

Monitore temperatura, consumo e estabilidade da GPU, e interrompa a execução
se houver sinais de superaquecimento ou instabilidade.
