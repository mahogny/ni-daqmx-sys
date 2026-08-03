#!/usr/bin/env sh
set -eu

header_dir="${NIDAQMX_INCLUDE_DIR:-/usr/include}"
allow_pattern='DAQmx.*'

if command -v bindgen >/dev/null 2>&1; then
  bindgen 'include/wrapper.h' \
    -o 'src/bindings.rs' \
    --allowlist-type "$allow_pattern" \
    --allowlist-function "$allow_pattern" \
    --allowlist-var "$allow_pattern" \
    --default-macro-constant-type signed \
    -- \
    -I"$header_dir"
else
  cargo run --example generate_bindings -- --include-dir "$header_dir" --output 'src/bindings.rs'
fi
