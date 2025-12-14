# LLVM 17 CMakeLists.txt for CMPass
# Note: Using MODULE library for LLVM 17 Pass plugin compatibility

# LLVM 17은 C++17이 필요함
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# LLVM 17 SDK의 include 디렉토리 찾기
if(LLVM_DIR)
    # LLVM_DIR이 /opt/llvm-17/lib/cmake/llvm 이면
    # /opt/llvm-17/include를 찾아야 함
    get_filename_component(LLVM_ROOT "${LLVM_DIR}" DIRECTORY)  # /opt/llvm-17/lib/cmake
    get_filename_component(LLVM_ROOT "${LLVM_ROOT}" DIRECTORY)  # /opt/llvm-17/lib
    get_filename_component(LLVM_ROOT "${LLVM_ROOT}" DIRECTORY)  # /opt/llvm-17
    set(LLVM_INCLUDE_DIR "${LLVM_ROOT}/include")
    message(STATUS "CMPass: Using LLVM include directory: ${LLVM_INCLUDE_DIR}")
else()
    # 환경 변수에서 LLVM17 경로 가져오기
    if(DEFINED ENV{LLVM17})
        set(LLVM_INCLUDE_DIR "$ENV{LLVM17}/include")
        message(STATUS "CMPass: Using LLVM17 from environment: $ENV{LLVM17}/include")
    else()
        message(FATAL_ERROR "CMPass: Cannot find LLVM include directory. Set LLVM_DIR or LLVM17 environment variable.")
    endif()
endif()

# LLVM 17: MODULE 타입은 독립 플러그인이므로 add_library 사용
add_library(CMPass MODULE
    AccumulatorOpInfo.cpp
    BitMatrix.cpp
    DataFlowAnalysis.cpp
    DataFlowEngine.cpp
    DataFlowResult.cpp
    DOALLTask.cpp
    DominatorSummary.cpp
    EnvBuilder.cpp
    InductionVariables.cpp
    # InterTask.cpp - LLVM 14: 레거시 PassManager 사용으로 인해 임시 비활성화
    InvariantManager.cpp
    IVStepperUtility.cpp
    LoopCarriedDependencies.cpp
    LoopDependenceInfo.cpp
    LoopEnvironment.cpp
    LoopFreeTask.cpp
    LoopGoverningIVAttribution.cpp
    LoopIterationDomainSpaceAnalysis.cpp
    Loops.cpp
    # LoopsMovec.cpp - LLVM 14: 레거시 PassManager 사용으로 인해 임시 비활성화
    LoopStructure.cpp
    LoopSummary.cpp
    LoopVariables.cpp
    MemoryCloningAnalysis.cpp
    PDG.cpp
    PDGAnalysis.cpp
    ScalarEvolutionDelinearization.cpp
    ScalarEvolutionReferencer.cpp
    SCC.cpp
    SCCAttrs.cpp
    SCCDAG.cpp
    SCCDAGAttrs.cpp
    StayConnectedNestedLoopForest.cpp
    Utils.cpp
)

# LLVM 14: 오래된 LLVM 3.4 소스 트리의 include 경로 제거
# 상위 CMakeLists.txt에서 자동으로 추가된 오래된 include 경로를 제거
get_target_property(CURRENT_INCLUDES CMPass INCLUDE_DIRECTORIES)
if(CURRENT_INCLUDES)
    list(REMOVE_ITEM CURRENT_INCLUDES 
        "${CMAKE_SOURCE_DIR}/include"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../include"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../../include"
    )
    set_target_properties(CMPass PROPERTIES INCLUDE_DIRECTORIES "${CURRENT_INCLUDES}")
endif()

# LLVM 14 SDK 헤더를 최우선 system include로 추가
# BEFORE와 SYSTEM을 함께 사용 (한 줄에)
target_include_directories(CMPass PRIVATE
    BEFORE SYSTEM ${LLVM_INCLUDE_DIR}
)

# C++17 표준 강제 설정 (상위 설정을 오버라이드)
# MODULE 타입의 경우 PREFIX와 SUFFIX 설정 (LLVM 14 기본값 사용)
set_target_properties(CMPass PROPERTIES
    CXX_STANDARD 17
    CXX_STANDARD_REQUIRED ON
    CXX_EXTENSIONS OFF
)

# 오래된 include 경로를 컴파일 옵션에서 명시적으로 제거
# 상위 CMakeLists.txt가 추가한 경로를 무효화
target_compile_options(CMPass PRIVATE
    # LLVM 14 헤더를 최우선으로 추가
    -I${LLVM_INCLUDE_DIR}
    # 오래된 LLVM 3.4 include 경로를 명시적으로 제거 (컴파일러가 무시하도록)
    # 주의: -I-는 더 이상 사용되지 않으므로, 대신 LLVM 14 헤더를 먼저 추가하여 우선순위를 높임
)

# LLVM 14: MODULE 타입의 경우 플러그인 확장자 설정
# LLVM_PLUGIN_EXT가 정의되지 않았을 수 있으므로 기본값 사용
if(NOT DEFINED LLVM_PLUGIN_EXT)
    set(LLVM_PLUGIN_EXT ".so")
endif()
set_target_properties(CMPass PROPERTIES
    PREFIX ""
    SUFFIX ${LLVM_PLUGIN_EXT}
    COMPILE_FLAGS "-fno-rtti"
)

# 2단계: 심볼 가시성 변경 및 링커 옵션 - 레거시 PassManager 충돌 방지
# 웹 검색 결과: -Wl,-znodelete 옵션이 segmentation fault를 해결할 수 있음
target_link_options(CMPass PRIVATE
    # 필요한 라이브러리만 링크 (불필요한 의존성 제거)
    -Wl,--as-needed
    # 플러그인 언로드 방지 - segmentation fault 해결에 도움
    -Wl,-znodelete
)

# llvmGetPassPluginInfo 함수는 Loops.cpp에서 constructor(101) 우선순위로 설정됨
# 이를 통해 레거시 PassManager 전역 생성자보다 먼저 실행되어 충돌 방지

# LLVM 14: 필요한 의존성 추가
# 참고: LLVMAnalysis가 레거시 PassManager를 포함할 수 있으므로,
# 최소한의 라이브러리만 링크하여 레거시 PassManager 충돌 방지
# 1단계: 최소한의 라이브러리만 링크 시도
# target_link_libraries(CMPass PRIVATE
#     LLVMCore
#     LLVMSupport
#     # LLVMAnalysis - 레거시 PassManager 포함 가능성으로 인해 임시 제거
#     # 필요한 분석 기능은 헤더만 포함하여 사용 (예: LoopInfo, ScalarEvolution, CallGraph)
#     # LLVMTransformUtils
#     # LLVMInstrumentation
# )

# LLVM 14: MODULE 타입은 독립 플러그인이므로 add_dependencies 불필요
# add_dependencies(CMPass LLVMInstrumentation)