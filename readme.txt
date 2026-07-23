Using CMake with the MinGW64 gcc compiler

simple.cpp is the main module.
funcs.cpp and funcs.h together form a program that demonstrates a couple of C++11 features: auto, lambdas, and passing a lambda to a template function.

In fact you can compile these manually without using CMake by calling g++ on the command line:
g++ simple.cpp funcs.cpp -ohello.exe

CMake generates a compile_commands.json in the build directory.

The clangd extension of VSCode/VSCodium is set to
  "clangd.path": "{path-to-clangd}/clangd.exe",
  "clangd.arguments": [
    "--compile-commands-dir=${workspaceFolder}/build",
    "--completion-style=detailed",
    "--header-insertion=never"
  ]



Immer noch Probleme!

Suche im Log nach:
#include "..." search starts here:
#include <...> search starts here:
  ...
End of search list.

  https://clangd.llvm.org/guides/system-headers
