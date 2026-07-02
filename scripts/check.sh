#!/usr/bin/env zsh
set -euo pipefail

echo "=== cargo test ==="
cargo test --workspace

echo ""
echo "=== cargo fmt ==="
cargo fmt --check

echo ""
echo "=== cargo clippy ==="
cargo clippy --workspace -- -D warnings

echo ""
echo "All checks passed."
