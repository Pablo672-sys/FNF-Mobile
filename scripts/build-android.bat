@echo off
setlocal
cd /d "%~dp0\.."
echo Building FNF Mobile for Android...
haxelib run lime build android -release
if errorlevel 1 (
  echo.
  echo BUILD FAILED. Check MOBILE-START-HERE.md and the error above.
  pause
  exit /b 1
)
echo.
echo Build completed. Look in export\release\android\bin\ for the APK.
pause
