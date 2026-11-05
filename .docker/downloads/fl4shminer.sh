#!/bin/bash


download_fl4shminer() {
    set -e;
    local VERSION_TAG="$1";
    local LATEST="0";
    if [ "${VERSION_TAG}" == "latest" ]; then
        VERSION_TAG=$(wget -qO- "https://api.github.com/repos/Fl4sh9174/Fl4shMiner/releases/latest" | grep '"tag_name":' | sed -E 's/.*"([^"]+)".*/\1/');
        LATEST="1";
    fi

    if [ ! -d "./fl4shminer_${VERSION_TAG}" ]; then
        echo ">> Download Fl4shMiner ${VERSION_TAG} and extract files:";
        wget -qO- "https://github.com/Fl4sh9174/Fl4shMiner/releases/download/${VERSION_TAG}/fl4shminer-${VERSION_TAG}.tar.gz" | tar -xzvf - -C /miners;
        chown -R miners:miners ./fl4shminer;
        chmod +x ./fl4shminer/fl4shminer;
        mv ./fl4shminer "./fl4shminer_${VERSION_TAG}";
    else
        echo ">> Fl4shMiner ${VERSION_TAG} directory already exists; skipping download.";
    fi
    
    if [ "${LATEST}" == "1" ]; then
        echo ">> Creating symlink for latest version: ${VERSION_TAG}";
        ln -sfn "./fl4shminer_${VERSION_TAG}" "./fl4shminer_latest";
    fi
}
