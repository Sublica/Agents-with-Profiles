#!/usr/bin/env bash
# Single-shot verification gate for awp: format, lint, test, and the
# trimmed no-adapter / single-adapter builds. The exhaustive adapter
# matrix lives in scripts/feature-matrix.sh.
set -euo pipefail
cd "$(dirname "$0")/.."

cargo fmt --check
cargo clippy --locked --workspace --all-targets --all-features -- -D warnings
cargo clippy --locked --workspace --lib --bins --all-features -- -D warnings -D clippy::panic -D clippy::let_underscore_must_use
cargo test --locked --all-targets
cargo clippy --locked --all-targets --no-default-features -- -D warnings
cargo test --locked --all-targets --no-default-features
cargo check --locked --all-targets --no-default-features --features codex
