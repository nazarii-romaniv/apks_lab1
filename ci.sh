#!/usr/bin/env bash
set -euo pipefail

cargo --version
cargo fmt --all -- --check
cargo clippy --all-targets -- -D warnings
cargo build --release
cargo test --release
./target/release/hello
echo "[ci] OK"
