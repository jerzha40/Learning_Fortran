cmake_minimum_required(VERSION 3.10.0)
project(fortcmake VERSION 0.1.0 LANGUAGES C CXX Fortran)

# Fortran 共享库（DLL/so）
add_library(fmath SHARED
    src/fmath.f90
)

# 可执行程序，链接 Fortran 库
add_executable(app
    src/main.cpp
)

target_link_libraries(app PRIVATE fmath)

# 可选：设置输出目录更清晰
set_target_properties(fmath PROPERTIES
    OUTPUT_NAME "fmath" # libfmath.so / fmath.dll
)

