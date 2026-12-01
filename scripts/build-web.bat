@echo off
setlocal
cd /d "%~dp0\.."
echo Building FNF Mobile for HTML5...
haxelib run lime build html5 -release
if errorlevel 1 (
  echo.
  echo BUILD FAILED. Check MOBILE-START-HERE.md and the error above.
  pause
  exit /b 1
)
if not exist pwa\game mkdir pwa\game
xcopy /E /I /Y export\release\html5\bin\* pwa\game\
if errorlevel 1 (
  echo Could not copy the HTML5 build. Check export\release\html5\bin\.
  pause
  exit /b 1
)
echo.
echo Web build copied to pwa\game\. Publish the pwa folder with GitHub Pages.
pause
