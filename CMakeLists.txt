cmake_minimum_required (VERSION 3.10.0)

project (CMake_Clangd_Test)

# erzeuge ein compile_commands.json
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
# damit die Compiler-Includes auch gefunden werden
set(CMAKE_C_STANDARD_INCLUDE_DIRECTORIES ${CMAKE_C_IMPLICIT_INCLUDE_DIRECTORIES})
set(CMAKE_CXX_STANDARD_INCLUDE_DIRECTORIES ${CMAKE_CXX_IMPLICIT_INCLUDE_DIRECTORIES})

add_executable(hello
  main.cpp
  funcs.cpp
)
