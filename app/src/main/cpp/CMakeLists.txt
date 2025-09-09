# CMakeLists.txt for Android NDK + Rust integration

cmake_minimum_required(VERSION 3.22.1)

project("rustndk")

# 设置 C++ 标准
set(CMAKE_CXX_STANDARD 17)

# 创建我们的本地库
add_library(rustndk SHARED
    native-lib.cpp
)

# 链接系统库
target_link_libraries(rustndk
    log
)

# 包含目录
target_include_directories(rustndk PRIVATE
    ${CMAKE_CURRENT_SOURCE_DIR}
)
