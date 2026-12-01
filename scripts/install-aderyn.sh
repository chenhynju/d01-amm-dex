#!/usr/bin/env bash
set -euo pipefail
# Upstream withdrew its release binaries on 2026-11-13.
toolchain=nightly-2025-09-20
rustup toolchain install "$toolchain" --profile minimal
cargo +"$toolchain" install --locked --git https://github.com/Cyfrin/aderyn --rev a288420403cb1ae5f38ce606c3a6d4e605b9c81d --root "$1" aderyn
"$1/bin/aderyn" --version
