#!/bin/bash
set -e;

__ALGORITHM="${1:-QUAN}";  # Default to QUAN if not specified
__VERSION_TAG="${2:-latest}";  # Default to latest if not specified

project_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source "${project_dir}/.docker/image.sh"

API_PORT="20080"

WORKER_NAME="multi-zd01"

WALLET_BTC="bc1qvkd7x227z0urkzzlky8hlgve5j5s4ha9swkaxt" # Binance
WALLET_CPAY="cryptix:qzfsfy9glm4prqlqxas7t7t3ypgat47zkgmedxwltr9xwyhpvp2kgdh8nslge" # Browser: https://wallet.cryptix-network.org/
# WALLET_CPAY="cryptix:qqzfpzzzv66vjfyru6r9nfz9lxxkht72t4wdvu4tsfs96r89rumvqf6j3eaae" # SafeTrade - Minimum Deposit Amount: 1000 CPAY
WALLET_PRL="prl1pkeapkq4t0yudgyxqsmev5tzgrst2w4lspjrsfx2evuxv84zks6vsnfe5v4" # SafeTrade - Minimum Deposit Amount: 1 PRL
WALLET_MDL="mdl1pprpse62zvnexs6ra6tsuhu5qg2sp8k9qqsun8nlpfqw0uw6e3nkqk997vp" # Local
WALLET_OGG="0xE4d27f9605F650C7d264A2c87972F9cA6F18f2b1" # Local
# WALLET_OGG="0x2D45fe37C8427D47F843d21bD9ca70e6EaC84A88" # nonkyc
WALLET_NOID="o16pxnqryt5agx9v29qmc5fmtdyph4v595lxzryd889u3rahevpynsmfmdnk" # SafeTrade - Minimum Deposit Amount: 10 NOID
WALLET_QUAN="qzoSswcbTSMBvWwUmMWPjq3AKiRv9hGA6uCDzwic1w1ZYdZZu" # SafeTrade - Minimum Deposit Amount: 0.1 QUANTUS
WALLET_CSD="0x0c5f9ceb0479b5545bf0abb9c62960e2a5ae21af" # SafeTrade - Minimum Deposit Amount: 1 PRL
WALLET_CLORE="0x5778ded826b718ec7fcb76df2ae5376d4752ac62" # SafeTrade (ETH) - Minimum Deposit Amount: 1000 CLORE

HIVE_PASS="" # HiveOS
HIVE_TOKEN="" # HiveOS

echo "=== 1. Baixando a imagem do Harbor ==="
if ! docker pull "${PEARL_MINER_IMAGE}"; then
    if ! docker image inspect "${PEARL_MINER_LOCAL_IMAGE}" >/dev/null; then
        printf 'Falha no download do Harbor e imagem local indisponível: %s\n' "${PEARL_MINER_LOCAL_IMAGE}" >&2
        exit 1
    fi

    PEARL_MINER_IMAGE="${PEARL_MINER_LOCAL_IMAGE}"
    printf 'Falha no download do Harbor. Usando a imagem local %s.\n' "${PEARL_MINER_IMAGE}" >&2
fi

echo "=== 2. Aplicando Otimizações na RTX 4090 ==="
# Ativa o modo de persistência do driver
sudo nvidia-smi -pm 1


# Remove o limite customizado e restaura o Power Limit original de fábrica da BIOS
#sudo nvidia-smi -rgc

# Define o limite de consumo para 530W
sudo nvidia-smi -pl 530

# Trava a frequência do núcleo em 2610 MHz
#sudo nvidia-smi --lock-gpu-clocks=2610 # PRL
sudo nvidia-smi --lock-gpu-clocks=2505 # CPAY
# sudo nvidia-smi --lock-gpu-clocks=1850 # RVN

# Trava a frequência do núcleo em 2800 MHz
#sudo nvidia-smi --lock-gpu-clocks=2800

# Trava a frequência do núcleo em 3165 MHz
#sudo nvidia-smi --lock-gpu-clocks=3165

# Remove a trava de frequência do núcleo (Core)
#sudo nvidia-smi --reset-gpu-clocks

# Trava a frequência absoluta da memória em 5001 MHz
# sudo nvidia-smi --lock-memory-clocks=5001 # PRL
sudo nvidia-smi --lock-memory-clocks=5001 # CPAY

# sudo nvidia-smi --reset-memory-clocks; # RVN


# Remove a trava de frequência da memória
#sudo nvidia-smi --reset-memory-clocks


container_id="$(docker ps --all --quiet --filter 'name=^/pearl-miner$')"
if [ -n "${container_id}" ]; then
    docker rm -f "${container_id}"
fi

cd -- "${project_dir}"


echo "=== 3. Carregando scripts de mineradores ==="

# Carrega todos os scripts da pasta miners
if [ -d "./miners" ]; then
    for script in ./miners/*.sh; do
        if [ -f "$script" ]; then
            source "$script"
        fi
    done
fi


echo "=== 4. Iniciando o minerador ==="
# Escolha o minerador desejado e a versão correspondente

docker_run_fl4shminer "${__VERSION_TAG}" "${__ALGORITHM}"
# docker_run_HiveOS


# docker_run_srbminer_list_devices "3.5.4" # -- TODO: Download local

## CPAY
# docker_run_cryptix_miner "0.2.10" # -- TODO: Download local
# docker_run_fl4shminer "v1.2.4" # -- TODO: Download local
# docker_run_fl4shminer "v1.3.1"
# docker_run_fl4shminer "latest" "CPAY"

## QUAN
# docker_run_fl4shminer "latest" "QUAN"

## NOID
# docker_run_fl4shminer "latest" "NOID"

## RVN
# docker_run_srbminer "3.5.4" "RVN" # -- TODO: Download local
# docker_run_gminer "3.44" # -- TODO: Download local

## PRL
# docker_run_srbminer "3.5.7" "PRL"
# docker_run_alpha_miner "1.7.7" # -- TODO: Download local
# docker_run_alpha_miner "latest" # -- TODO: Download local
# docker_run_alpha_miner_direct "1.7.7" # -- TODO: Download local
# docker_run_alpha_miner_direct "latest" # -- TODO: Download local
# docker_run_fl4shminer "latest" "PRL"

## OGG
# docker_run_gminer "3.44" "OGG" # -- TODO: Download local
# docker_run_srbminer "3.4.9" "OGG" # -- TODO: Download local
# docker_run_srbminer "3.5.4" "OGG" # -- TODO: Download local
# docker_run_oggminer "1.0.0"

echo "=== Concluído! O minerador está rodando em segundo plano. ==="

docker logs pearl-miner -f
