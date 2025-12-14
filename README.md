# MoveQ Submission (LLVM 17)

## What’s Included
- `Data_Evidence/`: THP 스케일링 표, perf/strace 분석, OOB 검증 로그.
- `SourceCode/Catamaran-Next/`: LLVM 17 포팅본 (CMPass + runtime, 빌드 부산물 없음).
- `examples/`: `MoveC-2mm.c`, `MoveC-2mm-oob.c` 핵심 재현 소스.
- `scripts/`: `build-llvm17.sh`(CMPass 빌드), `verify_safety.sh`(OOB 일치 검증).
- `docker/Dockerfile.llvm17`: 재현용 베이스 이미지.

## Prerequisites
- Docker (권장). 컨테이너 내 `/workspace/MoveQ_Submission` 기준.
- 권장 자원: 8 vCPU / 16GB RAM.

## Quick Start (Docker)
```bash
# 1) 이미지 빌드 & 컨테이너 진입
docker build -f docker/Dockerfile.llvm17 -t catamaran:llvm17 .
docker run -it --rm -v "$PWD":/workspace -w /workspace/MoveQ_Submission catamaran:llvm17 /bin/bash

# 2) CMPass 빌드 (LLVM 17)
./scripts/build-llvm17.sh
# 결과: /workspace/build-catamaran-17/llvm/lib/Transforms/CMPass/CMPass.so

# 3) Spatial Safety 검증 (β/γ OOB 일치 확인)
cd examples
LLVM_BIN=/opt/llvm-17/bin PLUGIN=/workspace/build-catamaran-17/llvm/lib/Transforms/CMPass/CMPass.so \
  ../scripts/verify_safety.sh
```

## Evidence
- 성능/스케일링: `Data_Evidence/PERFORMANCE_THP_TABLES.md`
- perf/strace 분석: `Data_Evidence/PERF_ANALYSIS_SUMMARY.md`
- OOB Fault Injection 로그: `Data_Evidence/OOB_DEBUGGING_REPORT.md`

## Notes
- MoveQ = Catamaran-Next(LLVM 17) 기반 병렬화 경로. 핵심 로직:
  - `llvm/lib/Transforms/CMPass/DOALLTask.cpp`: Deep Copy (`__catamaran_alloc_env`) 포함.
  - `runtime/ThreadPool.cpp`: 64MB slab + 조건변수 스레드풀.
- MoveQ_Report.pdf는 이 디렉토리에 추가 후 압축/제출하세요.
