#!/bin/bash

set -e

cd ${KOKORO_ARTIFACTS_DIR}/github/googleapis
cp .kokoro/.bazelrc $HOME/.bazelrc
CACHE_BUCKET=client-libraries-bazel-cache-github
# The bucket deletes objects 7 days after creation. Action cache entries are
# rewritten (resetting their age) while the blobs they reference are not, so
# cache hits can point at deleted outputs. Downloading all outputs turns a
# missing blob into a cache miss instead of a build failure, overriding
# --remote_download_toplevel from .bazelrc.
CACHE_CMDLINE="--remote_cache=https://storage.googleapis.com/${CACHE_BUCKET} --google_default_credentials --remote_download_all --experimental_remote_cache_eviction_retries=5"

#
# Run build and tests
#
${BAZELISK_BIN} --output_user_root=${BAZEL_ROOT} build ${CACHE_CMDLINE} --keep_going //...
${BAZELISK_BIN} --output_user_root=${BAZEL_ROOT} test ${CACHE_CMDLINE} --flaky_test_attempts=3 --keep_going //...
