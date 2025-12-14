# MoveQ Contribution Map (Catamaran-Next, LLVM 17)

Purpose: clarify which parts are our work vs. upstream (Catamaran ISSTA'23, MoveC runtime).

## Upstream / Third-Party (kept, minimal changes)
- MoveC runtime and instrumentation stubs (original authors: movec project). Files under `SourceCode/Catamaran-Next/runtime/*` other than our noted changes below.
- Examples `MoveC-2mm.c`, `MoveC-2mm-oob.c` derived from MoveC-instrumented PolyBench; patched only for LLVM 17 compatibility and OOB fault injection.
- Docker base: `docker/Dockerfile.llvm17` uses Ubuntu/LLVM binaries; no custom code beyond setup.

## Our Contributions (LLVM 17 port + MoveQ)
- LLVM 17 pass port and parallelization logic: `SourceCode/Catamaran-Next/llvm/lib/Transforms/CMPass/*`
  - `DOALLTask.cpp`: Deep Copy (`__catamaran_alloc_env`) for opaque pointers, task env packing, slab reset calls.
  - New PassManager wiring, opaque pointer handling (access width via Load/Store + DataLayout), loop analyses to select DOALL candidates.
- Runtime modernization:
  - `runtime/ThreadPool.cpp`: single-producer 64MB slab allocator (bump pointer, reset on wait), per-worker mutex+condition_variable (replacing sched_yield spin).
  - Minor glue in `runtime/catamaran_runtime.cpp` to integrate slab reset hooks.
- Tooling/docs for reproducibility:
  - Scripts: `scripts/build-llvm17.sh`, `scripts/verify_safety.sh`.
  - Evidence tables/logs: `Data_Evidence/*` (THP tables, perf/strace summary, OOB fault injection report).
  - Top-level `README.md` (this submission), contribution map (this file).

## Not in Scope / Unmodified
- Other LLVM versions (`Catamaran-llvm-3.x/14`) and legacy build scripts are excluded from submission.
- Non-MoveC sanitizers (e.g., SoftBoundCETS) are referenced only in text; no code changes.
