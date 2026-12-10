@echo off
setlocal EnableExtensions DisableDelayedExpansion
pushd "%~dp0" || goto :path_error
where node.exe >nul 2>&1
if errorlevel 1 goto :node_error
echo Starting SensorWatch. Press Ctrl+C to stop.
node.exe "scripts\start.mjs"
set "RESULT=%ERRORLEVEL%"
echo.
if "%RESULT%"=="0" (
    echo SensorWatch stopped.
) else (
    echo SensorWatch exited with an error. See messages above and data\logs.
    pause
)
popd
exit /b %RESULT%

:node_error
echo Node.js not found. Install Node.js 22.21.0 or newer:
echo https://nodejs.org/en/download
popd
pause
exit /b 1

:path_error
echo Cannot open the project folder.
pause
exit /b 1
