#!/bin/bash
# Everything CI runs. Needs tmux and fish. Run before every push.
set -euo pipefail
cd "$(dirname "$0")/.."
cargo fmt --check
cargo clippy --all-targets -- -D warnings
cargo test
cargo build --release
tools/itest.sh
echo "check: ok"
