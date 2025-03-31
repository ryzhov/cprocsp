#!/bin/sh

. ./.env
. ./.env.local

tar xvzf "${CPROTAR}.tgz"

VERSION=$(dpkg-deb -f "${CPROTAR}"/lsb-cprocsp-base_*_all.deb Version)
DOCKERFILE="${ENV}"/Dockerfile
IMAGE=${REGISTRY}:${VERSION}

[ -f "${DOCKERFILE}" ] || { echo "dockerfile not found => ${DOCKERFILE}"; exit 1; }

echo "env => ${ENV}; image => ${IMAGE};"
set -xe

docker build --no-cache -t "${IMAGE}" -f "${DOCKERFILE}" --progress plain \
    --build-arg VERSION="${VERSION}" \
    --build-arg CPROTAR="${CPROTAR}" \
    .

# -- remove cprocsp directory --
rm -rf "${CPROTAR}"
