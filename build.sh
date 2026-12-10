#!/usr/bin/env bash
set -euo pipefail

project_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source "${project_dir}/.docker/image.sh"

docker build --tag "${PEARL_MINER_LOCAL_IMAGE}" --tag "${PEARL_MINER_IMAGE}" "${project_dir}"

if [ -z "${HARBOR_UPLOAD_CHUNK_BYTES:-}" ]; then
    docker push "${PEARL_MINER_IMAGE}"
    exit 0
fi

if ! command -v regctl >/dev/null; then
    printf 'Instale o regctl para publicar em blocos no Harbor.\n' >&2
    exit 1
fi

publish_dir="$(mktemp -d)"
trap 'rm -f -- "${publish_dir}/regctl.json" "${publish_dir}/image.tar"; rmdir -- "${publish_dir}"' EXIT
export REGCTL_CONFIG="${publish_dir}/regctl.json"

regctl registry set "${HARBOR_REGISTRY}" \
    --blob-chunk "${HARBOR_UPLOAD_CHUNK_BYTES}" --blob-max "${HARBOR_UPLOAD_CHUNK_BYTES}"
docker image save --output "${publish_dir}/image.tar" "${PEARL_MINER_IMAGE}"
regctl image import "${PEARL_MINER_IMAGE}" "${publish_dir}/image.tar"
