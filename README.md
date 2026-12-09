# CMake mit MinGW64 gcc

Using CMake with the MinGW64 gcc compiler


## Erste Versuche

Fundstücke im Netz:
<samp>simple.cpp</samp> is the main module.
<samp>funcs.cpp</samp> and <samp>funcs.h</samp> together form a program that demonstrates a couple of C++11 features: auto, lambdas, and passing a lambda to a template function.

In fact you can compile these manually without using CMake by calling **g++** on the command line:
```bash
g++ simple.cpp funcs.cpp -ohello.exe
```

**CMake** generates a <samp>compile_commands.json</samp> in the <samp>build</samp> directory.

The **clangd extension** of **VSCode/VSCodium** is set to
```json
{
  "clangd.path": "{path-to-clangd}/clangd.exe",
  "clangd.arguments": [
    "--compile-commands-dir=${workspaceFolder}/build",
    "--completion-style=detailed",
    "--header-insertion=never"
  ]
}
```

Immer noch Probleme: Die eigenen Header werden jetzt gefunden, die System-Includes noch nicht.

Suche im Log nach:
```
#include "..." search starts here:
#include <...> search starts here:
  ...
End of search list.
```
Erfolglos.

Eine Suche im Netz führte zunächst zur [clangd Dokumentation](https://clangd.llvm.org/guides/system-headers "").
Leider nicht zielführend.


Die einfache(!) Lösung (das hat mich ca. einen Tag gekostet...):
```
  set(CMAKE_CXX_STANDARD_INCLUDE_DIRECTORIES ${CMAKE_CXX_IMPLICIT_INCLUDE_DIRECTORIES})
```

Der Tipp kam von [hier](https://www.p-hu.de/2023/12/20/why-doesnt-clangd-lsp-find-my-compilers-system-headers/ "").


## Fehler in System-Headern unterdrücken

Eine lokale Datei namens <samp>.clangd</samp> konfiguriert nur das Parsen aller Dateien in diesem Verzeichnis und darunter. Die System-Header liegen woanders. Deshalb muss man eine globale Konfigurationsdatei <samp>AppData\Local\clangd\config.yaml</samp> anlegen.

```
# Konfiguration für clangd
# Für MinGW64 ein paar Meldungen in den Header-Dateien unterdrücken

CompileFlags:
  Add:
    - -ferror-limit=0  

Diagnostics:
  Suppress:
    - invalid_token_after_toplevel_declarator # Expected ';' after top level declarator
    - warn_pragma_pop_macro_no_push           # Pragma pop_macro could not pop 'snprintf', no matching push_macro
    - warn_pragma_pack_no_pop_eof             # Unterminated '#pragma pack (push, ...)' at end of file
```

Das Ergebnis:
```
No problems have been detected in the workspace.
```

***Tada!!!***


