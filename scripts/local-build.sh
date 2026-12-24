#!/usr/bin/env bash
set -euo pipefail

image="${IMAGE:-qwenpaw-all-in-one-hfs:dev}"
base_image_ref="${BASE_IMAGE_REF:-node:22-slim@sha256:6c74791e557ce11fc957704f6d4fe134a7bc8d6f5ca4403205b2966bd488f6b3}"
qwenpaw_source_repo="${QWENPAW_SOURCE_REPO:-https://github.com/agentscope-ai/QwenPaw.git}"
qwenpaw_source_ref="${QWENPAW_SOURCE_REF:-48ed7eb7d51e12642b46d2e293d85363af9b828b}"
qwenpaw_source_version="${QWENPAW_SOURCE_VERSION:-2.3.1}"
qwenpaw_console_bundle_url="${QWENPAW_CONSOLE_BUNDLE_URL:-https://github.com/BlueSkyXN/QwenPaw-all-in-one-HFS/releases/download/qwenpaw-console-48ed7eb7/qwenpaw-console-48ed7eb7d51e12642b46d2e293d85363af9b828b.tar.gz}"
qwenpaw_console_bundle_sha256="${QWENPAW_CONSOLE_BUNDLE_SHA256:-e4e2ff9d5c89bc74dae9892925e0820d4f4b27953db9911887550857d9c2c9ed}"
uv_version="${UV_VERSION:-0.7.20}"

args=(
  --build-arg "BASE_IMAGE_REF=${base_image_ref}"
  --build-arg "QWENPAW_SOURCE_REPO=${qwenpaw_source_repo}"
  --build-arg "QWENPAW_SOURCE_REF=${qwenpaw_source_ref}"
  --build-arg "QWENPAW_SOURCE_VERSION=${qwenpaw_source_version}"
  --build-arg "QWENPAW_CONSOLE_BUNDLE_URL=${qwenpaw_console_bundle_url}"
  --build-arg "QWENPAW_CONSOLE_BUNDLE_SHA256=${qwenpaw_console_bundle_sha256}"
  --build-arg "UV_VERSION=${uv_version}"
)

docker build -t "$image" "${args[@]}" .
