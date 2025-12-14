cmake_minimum_required(VERSION 3.20)
project(CMPass)

# C++17 required
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Find LLVM
find_package(LLVM REQUIRED CONFIG)

# Add CMPass subdirectory
add_subdirectory(llvm/lib/Transforms/CMPass)

