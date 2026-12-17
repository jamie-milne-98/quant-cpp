cmake_minimum_required(VERSION 3.18)
project(cpp_py_demo CXX)
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

include(FetchContent)
FetchContent_Declare(googletest GIT_REPOSITORY https://github.com/google/googletest.git GIT_TAG v1.18.0)
FetchContent_Declare(pybind11 GIT_REPOSITORY https://github.com/pybind/pybind11.git GIT_TAG v3.1.0)
FetchContent_MakeAvailable(googletest pybind11)

# Core library: plain C++, no Python dependency.
add_library(quant_core cpp/src/stats.cpp)
target_include_directories(quant_core PUBLIC cpp/include)
set_target_properties(quant_core PROPERTIES POSITION_INDEPENDENT_CODE ON)  # needed to link into the .so

# GoogleTest
enable_testing()
add_executable(quant_tests cpp/tests/test_stats.cpp)
target_link_libraries(quant_tests PRIVATE quant_core GTest::gtest_main)
include(GoogleTest)
gtest_discover_tests(quant_tests)

# Python module: import quant_cpp
pybind11_add_module(quant_cpp cpp/bindings/module.cpp)
target_link_libraries(quant_cpp PRIVATE quant_core)
