REM Make sure cmake.exe, gcc.exe, g++.exe and mingw32-make.exe are in the Path
@echo off
if not exist build mkdir build
cd build 
cmake -G"MinGW Makefiles" -DCMAKE_C_COMPILER="gcc.exe" -DCMAKE_CXX_COMPILER="g++.exe" -DCMAKE_VERBOSE_MAKEFILE=1 ..
make
cd ..
echo CMakeMinGW: Results available in 'build' folder