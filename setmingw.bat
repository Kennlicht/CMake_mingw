@echo off
if not "%MINGW%"=="" goto error
echo Setting environment for MinGW64 gcc...
set MINGW=C:\DevTools\mingw64
set PATH=%MINGW%\bin;%PATH%
goto :done

:error
echo Error setting MINGW!
echo already set to %MINGW%

:done
echo done.
echo.
