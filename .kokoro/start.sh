#!/bin/bash

set -e

export BAZEL_ROOT=/bazel_root
export KOKORO_ROOT="${KOKORO_ROOT:-${KOKORO_ROOT_DIR%/}}"
HOST_KOKORO_ROOT="${KOKORO_HOST_ROOT_DIR:+${KOKORO_HOST_ROOT_DIR%/}}"
HOST_KOKORO_ROOT="${HOST_KOKORO_ROOT:-${KOKORO_ROOT}}"

docker container run \
  --env KOKORO_ROOT --env KOKORO_ARTIFACTS_DIR --env KOKORO_PIPER_DIR --env BAZEL_ROOT \
  --volume ${HOST_KOKORO_ROOT}:${KOKORO_ROOT} \
  --tmpfs ${BAZEL_ROOT}:exec \
  --workdir ${KOKORO_ROOT} \
  --ipc=host \
  --entrypoint ${KOKORO_ARTIFACTS_DIR}/github/googleapis/.kokoro/build.sh \
  gcr.io/gapic-images/googleapis:prod

