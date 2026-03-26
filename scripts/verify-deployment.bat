@echo off
REM Windows cmd verification script for frontend/backend availability
REM Usage: verify-deployment.bat [FRONTEND_URL] [BACKEND_URL]
setlocal enabledelayedexpansion
set "FRONTEND_URL=%~1"
if "%FRONTEND_URL%"=="" set "FRONTEND_URL=http://localhost"
set "BACKEND_URL=%~2"
if "%BACKEND_URL%"=="" set "BACKEND_URL=http://localhost:8080"
echo Frontend URL: %FRONTEND_URL%
echo Backend URL: %BACKEND_URL%

echo.
echo Checking backend health endpoints...
for %%E in ("/api/health" "/actuator/health" "/health") do (
  set "URL=%BACKEND_URL%%%~E"
  for /f "delims=" %%C in ('curl -s -o NUL -w "%%{http_code}" "%BACKEND_URL%%%~E" 2^>^&1') do (
    echo %BACKEND_URL%%%~E status: %%C
  )
)

echo.
echo Checking frontend root...
for /f "delims=" %%F in ('curl -s -o NUL -w "%%{http_code}" "%FRONTEND_URL%/" 2^>^&1') do (
  echo %FRONTEND_URL%/ status: %%F
)

echo.
echo Optional: perform demo API GETs (showing response body)
echo GET %BACKEND_URL%/api/students
curl -s "%BACKEND_URL%/api/students" || echo (no response)

echo.
echo Done.
endlocal
