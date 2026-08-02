#!/usr/bin/env sh
set -eu

header_dir="${NIDAQMX_INCLUDE_DIR:-/usr/include}"
allow_pattern='DAQmx.*'

bindgen 'include/wrapper.h' \
  -o 'src/bindings.rs' \
  --allowlist-type "$allow_pattern" \
  --allowlist-function "$allow_pattern" \
  --allowlist-var "$allow_pattern" \
  --default-macro-constant-type signed \
  -- \
  -I"$header_dir"
