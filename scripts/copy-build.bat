@echo off
REM Copy React build folder into Spring Boot static resources (Windows)
REM Usage: copy-build.bat ..\\frontend\\build ..\\backend\\src\\main\\resources\\static
if "%1"=="" (
  echo Usage: %0 path\\to\\frontend\\build path\\to\\backend\\static
  exit /b 1
)
if "%2"=="" (
  echo Usage: %0 path\\to\\frontend\\build path\\to\\backend\\static
  exit /b 1
)
robocopy "%~1" "%~2" /MIR
echo Copied build to %~2
