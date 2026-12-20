@echo off
setlocal

set "CLI=%~dp0..\cli\downy.js"
if not exist "%CLI%" set "CLI=%~dp0..\src\cli\downy.js"
if not exist "%CLI%" (
  echo downy: could not find CLI entrypoint>&2
  exit /b 1
)

where node >nul 2>nul
if not errorlevel 1 goto run_node

set "ELECTRON_RUN_AS_NODE=1"
set "APP_EXE=%~dp0..\..\Downy.exe"
if exist "%APP_EXE%" goto run_electron

set "APP_EXE=%~dp0..\node_modules\electron\dist\electron.exe"
if exist "%APP_EXE%" goto run_electron

echo downy: could not find Node.js or Downy executable>&2
exit /b 1

:run_node
node "%CLI%" %*
exit /b %ERRORLEVEL%

:run_electron
"%APP_EXE%" "%CLI%" %*
exit /b %ERRORLEVEL%
