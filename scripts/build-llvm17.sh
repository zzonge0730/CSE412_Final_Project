#!/bin/bash
# Build CMPass for Catamaran-Next (LLVM 17)

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ROOT_DIR="$SCRIPT_DIR"

echo "=========================================="
echo "Building Catamaran-Next (LLVM 17)"
echo "=========================================="
echo ""

if [ -d "/opt/llvm-17" ]; then
  echo "✓ Running inside Docker container"
  LLVM_DIR="/opt/llvm-17"
  SOURCE_DIR="/workspace/SourceCode/Catamaran-Next"
  BUILD_DIR="/workspace/build-catamaran-17"
else
  echo "⚠ Not inside Docker. LLVM17 env var must point to LLVM 17 install root."
  if [ -z "${LLVM17:-}" ]; then
    echo "Error: LLVM17 not set. Set LLVM17 or run inside docker/Dockerfile.llvm17 image."
    exit 1
  fi
  LLVM_DIR="$LLVM17"
  SOURCE_DIR="$ROOT_DIR/SourceCode/Catamaran-Next"
  BUILD_DIR="$ROOT_DIR/build-catamaran-17"
fi

echo "Source: $SOURCE_DIR"
echo "Build : $BUILD_DIR"
mkdir -p "$BUILD_DIR"
cd "$BUILD_DIR"

echo ""
echo "Configuring CMake..."
cmake -G Ninja \
  -DCMAKE_BUILD_TYPE=Release \
  -DLLVM_DIR="$LLVM_DIR/lib/cmake/llvm" \
  -DCMAKE_CXX_STANDARD=17 \
  "$SOURCE_DIR"

echo ""
echo "Building CMPass..."
ninja CMPass

echo ""
PLUGIN="$BUILD_DIR/llvm/lib/Transforms/CMPass/CMPass.so"
if [ -f "$PLUGIN" ]; then
  echo "✓ Build successful: $PLUGIN"
  ls -lh "$PLUGIN"
else
  echo "✗ Build failed - CMPass.so not found"
  exit 1
fi

echo ""
echo "Next steps:"
echo "1) Verify plugin: ${LLVM_DIR}/bin/opt -load-pass-plugin=$PLUGIN -passes=Loops -disable-output /tmp/test.ll"
echo "2) Run example (inside container):"
echo "   cd /workspace/examples/llvm17"
echo "   ${LLVM_DIR}/bin/clang -S -emit-llvm MoveC-2mm.c -o MoveC-2mm.ll"
echo "   ${LLVM_DIR}/bin/opt -load-pass-plugin=$PLUGIN -passes=Loops MoveC-2mm.ll -o CM-MoveC-2mm.bc"
echo "   ${LLVM_DIR}/bin/clang++ -std=c++17 -O3 -pthread -DNUM_THREADS=8 CM-MoveC-2mm.bc /workspace/runtime/ThreadPool.cpp -lm -o CM-MoveC-2mm"
echo "   /usr/bin/time -p ./CM-MoveC-2mm 0 64 64 64 64"

