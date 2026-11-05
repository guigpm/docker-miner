#!/bin/bash

docker_run_HiveOS() {
	set -e;

    # Verifica se as variáveis de ambiente necessárias estão definidas
    if [ -z "${HIVE_PASS}" ] || [ -z "${HIVE_TOKEN}" ]; then
        echo "Erro: As variáveis de ambiente HIVE_PASS e HIVE_TOKEN devem estar definidas."
        exit 1
    fi

	# Core Clock Offset: +250 MHz
	# Lock Core Clock: 2490 MHz
	# Lock Memory Clock: 810 MHz
	# Hashrate: ±306 TH/s
	# Consumo: 311 W

	# sudo nvidia-smi --lock-gpu-clocks=2610; # PRL
	# sudo nvidia-smi --lock-memory-clocks=5001; # PRL
	
	# Usando "Offset" de uma forma diferente
	sudo nvidia-smi --lock-gpu-clocks=2490,2750;
	sudo nvidia-smi -pl 325;
	sudo nvidia-smi --lock-memory-clocks=5001; # necessário para o restante do sistema

    echo "Iniciando o HiveOS com as credenciais fornecidas..."
    docker run -d \
        --name pearl-miner \
        --restart unless-stopped \
        --ipc=host \
        --gpus all \
        --cap-add=SYS_ADMIN \
        -e NVIDIA_DRIVER_CAPABILITIES=compute,utility \
        -e HIVE_ID="5776791" \
        -e HIVE_PASS="${HIVE_PASS}" \
        -e HIVE_TOKEN="${HIVE_TOKEN}" \
        -e HIVE_WORKER="Rig_MattioliPc" \
        hanaik/hiveos:latest
}