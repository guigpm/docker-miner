#!/usr/bin/env bash
set -euo pipefail

project_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source "${project_dir}/.docker/image.sh"

# O Harbor responde HTTP 413 para o envio monolithic da camada principal da
# imagem. O regctl envia em blocos por padrão; a variável pode sobrescrever o
# tamanho do bloco quando definida.
HARBOR_UPLOAD_CHUNK_BYTES="${HARBOR_UPLOAD_CHUNK_BYTES:-536870912}"

docker build --tag "${PEARL_MINER_LOCAL_IMAGE}" --tag "${PEARL_MINER_IMAGE}" "${project_dir}"

if ! command -v regctl >/dev/null; then
    printf 'Aviso: regctl não encontrado; usando docker push comum.\n' >&2
    printf 'Instale o regctl se o Harbor responder HTTP 413.\n' >&2
    docker push "${PEARL_MINER_IMAGE}"
    exit 0
fi

publish_dir="$(mktemp -d)"
trap 'rm -rf -- "${publish_dir}"' EXIT
export REGCTL_CONFIG="${publish_dir}/regctl.json"

regctl registry set "${HARBOR_REGISTRY}" \
    --blob-chunk "${HARBOR_UPLOAD_CHUNK_BYTES}" --blob-max "${HARBOR_UPLOAD_CHUNK_BYTES}"

printf 'Exportando a imagem %s para envio...\n' "${PEARL_MINER_IMAGE}"
docker image save --output "${publish_dir}/image.tar" "${PEARL_MINER_IMAGE}"

tar_list="$(tar -tf "${publish_dir}/image.tar")"
ck_size="$(numfmt --to=iec-i --suffix=B "${HARBOR_UPLOAD_CHUNK_BYTES}")"

if grep -Eqx '(\./)?oci-layout' <<<"${tar_list}" && grep -Eqx '(\./)?index\.json' <<<"${tar_list}"; then
    oci_dir="${publish_dir}/oci"
    mkdir -p "${oci_dir}"
    tar -xf "${publish_dir}/image.tar" -C "${oci_dir}"
    rm -f -- "${publish_dir}/image.tar"
    printf 'Enviando para %s em blocos de %s...\n' "${PEARL_MINER_IMAGE}" "${ck_size}"
    regctl image copy "ocidir://${oci_dir}:latest" "${PEARL_MINER_IMAGE}"
else
    printf 'Enviando para %s em blocos de %s (sem barra de progresso para tar Docker clássico)...\n' \
        "${PEARL_MINER_IMAGE}" "${ck_size}"
    regctl image import "${PEARL_MINER_IMAGE}" "${publish_dir}/image.tar"
fi
