#!/bin/bash
set -e;

VERSION_TAG="$1";
__ALGORITHM="${2:-CPAY}";  # Default to CPAY if not specified
__WALLET="$3";
WORKER_NAME="${4:-zd01}";  # Default to zd01 if not specified

. /miners/downloads/fl4shminer.sh;

download_fl4shminer "${VERSION_TAG}";

printf "\n\n"

echo "    ███████╗██╗     ██╗  ██╗███████╗██╗  ██╗███╗   ███╗██╗███╗   ██╗███████╗██████╗ "
echo "    ██╔════╝██║     ██║  ██║██╔════╝██║  ██║████╗ ████║██║████╗  ██║██╔════╝██╔══██╗"
echo "    █████╗  ██║     ███████║███████╗███████║██╔████╔██║██║██╔██╗ ██║█████╗  ██████╔╝"
echo "    ██╔══╝  ██║     ╚════██║╚════██║██╔══██║██║╚██╔╝██║██║██║╚██╗██║██╔══╝  ██╔══██╗"
echo "    ██║     ███████╗     ██║███████║██║  ██║██║ ╚═╝ ██║██║██║ ╚████║███████╗██║  ██║"
echo "    ╚═╝     ╚══════╝     ╚═╝╚══════╝╚═╝  ╚═╝╚═╝     ╚═╝╚═╝╚═╝  ╚═══╝╚══════╝╚═╝  ╚═╝"

printf "\n"

sleep 1

echo "    ════════════════════════════════════════════════════════════"
echo "              LET THE MINING BEGIN: ${__ALGORITHM}"
echo "    ════════════════════════════════════════════════════════════"

printf "\n"

sleep 2

case "${__ALGORITHM}" in
    "CPAY")
        unbuffer ./fl4shminer_${VERSION_TAG}/fl4shminer \
            --algo cryptix-ox8 \
            --pool "stratum+tcp://stratum.cryptix-network.org:13094" \
            --wallet "${__WALLET}"
        ;;
    "NOID")
        pool="stratum+ssl://us.innovlab.cc:19601";
        # pool="stratum+ssl://us2.innovlab.cc:19601";
        # pool="stratum+ssl://eu.innovlab.cc:19601";
        # pool="stratum+ssl://eu2.innovlab.cc:19601";

        unbuffer ./fl4shminer_${VERSION_TAG}/fl4shminer \
            --algo noid \
            --pool "${pool}" \
            --wallet "${__WALLET}.${WORKER_NAME}" \
            -pass x
        ;;
    "QUAN")
        unbuffer ./fl4shminer_${VERSION_TAG}/fl4shminer \
            --algo quantus \
            --pool "stratum+tcp://qtc.kryptex.network:7049" \
            --wallet "${__WALLET}.${WORKER_NAME}" \
            -pass x
        ;;
    "PRL")
        pool="prl-br.kryptex.network:7048";
        # pool="prl-us.kryptex.network:7048";

        unbuffer ./fl4shminer_${VERSION_TAG}/fl4shminer \
            --algo pearlhash \
            --pool "${pool}" \
            --wallet "${__WALLET}.${WORKER_NAME}" \
            -pass x
        ;;
    *)
        echo "Invalid algorithm specified. Use 'CPAY', 'NOID', or 'QUAN'."
        exit 1;
        ;;
esac
