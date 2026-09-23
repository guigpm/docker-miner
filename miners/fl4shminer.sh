#!/bin/bash


docker_run_fl4shminer_CPAY() {
    set -e;
    local VERSION_TAG="$1";

	sudo nvidia-smi --lock-gpu-clocks=2505; # CPAY
	sudo nvidia-smi --lock-memory-clocks=5001; # CPAY

	docker run -d \
	  --name pearl-miner \
	  --restart unless-stopped \
	  --ipc=host \
	  --gpus all \
	  -e NVIDIA_DRIVER_CAPABILITIES=compute,utility \
	  pearl-multiminerador:latest \
	    /miners/run/fl4shminer.sh "${VERSION_TAG}" "CPAY" "${WALLET_CPAY}" "${WORKER_NAME}"

	# docker run -d \
	#   --name pearl-miner \
	#   --restart unless-stopped \
	#   --ipc=host \
	#   --gpus all \
	#   -e NVIDIA_DRIVER_CAPABILITIES=compute,utility \
	#   pearl-multiminerador:latest  bash -c "\
	#     . /miners/downloads/fl4shminer.sh; \
	# 	download_fl4shminer \"${VERSION_TAG}\"; \
	# 	unbuffer ./fl4shminer_${VERSION_TAG}/fl4shminer \
	# 		--algo cryptix-ox8 \
	# 		--pool \"stratum+tcp://stratum.cryptix-network.org:13094\" \
	# 		--wallet \"${WALLET_CPAY}\" \
	#   ";

	    #cryptix:qzfsfy9glm4prqlqxas7t7t3ypgat47zkgmedxwltr9xwyhpvp2kgdh8nslge CPAY
	    #cryptix:qqzfpzzzv66vjfyru6r9nfz9lxxkht72t4wdvu4tsfs96r89rumvqf6j3eaae SafeTrade
}

docker_run_fl4shminer_NOID() {
    set -e;
    local VERSION_TAG="$1";

	# Core Clock Offset: 300 MHz
	# Lock Core Clock: 2505 MHz
	# Lock Memory Clock: 810 MHz
	# Hashrate: ±146,5 MH/s
	# Consumo: 285 W

	# sudo nvidia-smi --lock-gpu-clocks=2505; # NOID
	# sudo nvidia-smi --lock-memory-clocks=810; # NOID
	
	# Usando "Offset" de uma forma diferente
	sudo nvidia-smi --lock-gpu-clocks=2505,2805;
	sudo nvidia-smi -pl 300;
	sudo nvidia-smi --lock-memory-clocks=5001; # necessário para o restante do sistema

	docker run -d \
	  --name pearl-miner \
	  --restart unless-stopped \
	  --ipc=host \
	  --gpus all \
	  -e NVIDIA_DRIVER_CAPABILITIES=compute,utility \
	  pearl-multiminerador:latest \
	    /miners/run/fl4shminer.sh "${VERSION_TAG}" "NOID" "${WALLET_NOID}" "${WORKER_NAME}"
}

docker_run_fl4shminer_QUAN() {
    set -e;
    local VERSION_TAG="$1";

	# Core Clock Offset: 300 MHz
	# Lock Core Clock: 2505 MHz
	# Lock Memory Clock: 810 MHz
	# Hashrate: ±1160 MH/s
	# Consumo: 320 W

	# sudo nvidia-smi --lock-gpu-clocks=2505; # QUAN
	# sudo nvidia-smi --lock-memory-clocks=810; # QUAN
	
	# Usando "Offset" de uma forma diferente
	sudo nvidia-smi --lock-gpu-clocks=2505,2805;
	sudo nvidia-smi -pl 330;
	sudo nvidia-smi --lock-memory-clocks=5001; # necessário para o restante do sistema


	docker run -d \
	  --name pearl-miner \
	  --restart unless-stopped \
	  --ipc=host \
	  --gpus all \
	  -e NVIDIA_DRIVER_CAPABILITIES=compute,utility \
	  pearl-multiminerador:latest \
	    /miners/run/fl4shminer.sh "${VERSION_TAG}" "QUAN" "${WALLET_QUAN}" "${WORKER_NAME}"
}

docker_run_fl4shminer_PRL() {
	set -e;
	local VERSION_TAG="$1";

	# Core Clock Offset: 250 MHz
	# Lock Core Clock: 2490 MHz
	# Lock Memory Clock: 5001 MHz
	# Hashrate: ±312,5 TH/s
	# Consumo: 405 W

	# sudo nvidia-smi --lock-gpu-clocks=2610; # PRL
	# sudo nvidia-smi --lock-memory-clocks=5001; # PRL
	
	# Usando "Offset" de uma forma diferente
	sudo nvidia-smi --lock-gpu-clocks=2505,2805;
	sudo nvidia-smi -pl 415;
	sudo nvidia-smi --lock-memory-clocks=5001; # necessário para o restante do sistema


	docker run -d \
	  --name pearl-miner \
	  --restart unless-stopped \
	  --ipc=host \
	  --gpus all \
	  -e NVIDIA_DRIVER_CAPABILITIES=compute,utility \
	  pearl-multiminerador:latest \
	    /miners/run/fl4shminer.sh "${VERSION_TAG}" "PRL" "${WALLET_PRL}" "${WORKER_NAME}"
}


docker_run_fl4shminer() {
	set -e;
	local VERSION_TAG="$1";
	local ALGORITHM="${2:-CPAY}";  # Default to CPAY if not specified

	if [ "$ALGORITHM" == "CPAY" ]; then
		docker_run_fl4shminer_CPAY "${VERSION_TAG}";
	elif [ "$ALGORITHM" == "NOID" ]; then
		docker_run_fl4shminer_NOID "${VERSION_TAG}";
	elif [ "$ALGORITHM" == "QUAN" ]; then
		docker_run_fl4shminer_QUAN "${VERSION_TAG}";
	elif [ "$ALGORITHM" == "PRL" ]; then
		docker_run_fl4shminer_PRL "${VERSION_TAG}";
	else
		echo "Algoritmo não suportado: ${ALGORITHM}";
	fi
}
