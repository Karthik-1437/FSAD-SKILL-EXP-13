@echo off
REM Start the backend JAR (Windows)
REM Usage: run-backend.bat ..\\backend\\target\\your-app.jar
if "%1"=="" (
  echo Usage: %0 path\\to\\your-backend.jar
  exit /b 1
)
java -jar "%~1"
