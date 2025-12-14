#!/bin/bash
# Verify spatial safety parity (MoveC β vs Catamaran/MoveQ γ) on 2mm oob case.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

LLVM_BIN="${LLVM_BIN:-/opt/llvm-17/bin}"
PLUGIN="${PLUGIN:-$ROOT_DIR/build-catamaran-17/llvm/lib/Transforms/CMPass/CMPass.so}"
EXAMPLES_DIR="$ROOT_DIR/examples"
RUNTIME_DIR="$ROOT_DIR/SourceCode/Catamaran-Next/runtime"

if [ ! -x "$LLVM_BIN/clang" ]; then
  echo "Error: LLVM_BIN not set or clang not found at $LLVM_BIN"
  exit 1
fi

echo "=========================================="
echo "MoveQ Spatial Safety Verification (2mm OOB)"
echo "=========================================="
echo "LLVM_BIN : $LLVM_BIN"
echo "PLUGIN   : $PLUGIN"
echo "Examples : $EXAMPLES_DIR"
echo ""

# Build β (MoveC instrumented) reference
echo "[1/4] Building MoveC-2mm-oob (β)..."
cd "$EXAMPLES_DIR"
"$LLVM_BIN/clang" -S -emit-llvm MoveC-2mm-oob.c -o MoveC-2mm-oob.ll
"$LLVM_BIN/clang" -O3 MoveC-2mm-oob.c -o MoveC-2mm-oob

# Apply MoveQ pass (γ)
echo "[2/4] Running CMPass (MoveQ) ..."
if [ ! -f "$PLUGIN" ]; then
  echo "Error: CMPass plugin not found at $PLUGIN. Run scripts/build-llvm17.sh first."
  exit 1
fi
"$LLVM_BIN/opt" -load-pass-plugin="$PLUGIN" -passes=Loops MoveC-2mm-oob.ll -o CM-MoveC-2mm-oob.bc

# Build γ binary with runtime
echo "[3/4] Building CM-MoveC-2mm-oob (γ)..."
"$LLVM_BIN/clang++" -std=c++17 -O3 -pthread -DNUM_THREADS=8 \
  CM-MoveC-2mm-oob.bc "$RUNTIME_DIR/ThreadPool.cpp" -lm -o CM-MoveC-2mm-oob

# Execute both to check matching spatial errors
echo "[4/4] Running binaries (expect identical spatial errors)..."
echo ""
echo "---- MoveC β ----"
/usr/bin/time -p ./MoveC-2mm-oob 0 64 64 64 64 || true
echo ""
echo "---- MoveQ γ ----"
/usr/bin/time -p ./CM-MoveC-2mm-oob 0 64 64 64 64 || true

echo ""
echo "Done. Both runs should report the same OOB errors. If γ is silent, check plugin/runtime versions."

