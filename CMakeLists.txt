cmake_minimum_required (VERSION 4.0)

project (CMake_Clangd_Test)

# erzeuge ein compile_commands.json
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

# https://www.p-hu.de/2023/12/20/why-doesnt-clangd-lsp-find-my-compilers-system-headers/
set(CMAKE_CXX_STANDARD_INCLUDE_DIRECTORIES ${CMAKE_CXX_IMPLICIT_INCLUDE_DIRECTORIES})

#set(MINGW_SYS_INCLUDES
#  "C:/DevTools/mingw64/include/c++/15.2.0"
#  "C:/DevTools/mingw64/include/c++/15.2.0/x86_64-w64-mingw32"
#  "C:/DevTools/mingw64/include/c++/15.2.0/backward"
#  "C:/DevTools/mingw64/lib/gcc/x86_64-w64-mingw32/15.2.0/include"
#  "C:/DevTools/mingw64/include"
## "C:/DevTools/mingw64/include-fixed"
#  "C:/DevTools/mingw64/x86_64-w64-mingw32/include"
## "c:/DevTools/mingw64/lib/gcc/x86_64-w64-mingw32/15.2.0/include"
#)

add_executable(hello
  main.cpp
  funcs.cpp
)

#target_include_directories(hello
#  SYSTEM PRIVATE
#  ${MINGW_SYS_INCLUDES}
#)
