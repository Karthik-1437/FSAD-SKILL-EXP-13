@echo off
REM Generate env.js from environment variables (Windows)
REM Usage: generate-runtime-env.bat API_URL=http://backend:8080
setlocal enabledelayedexpansion
set "OUT=env.js"
(echo window._env_ = {) > %OUT%
for %%V in (%*) do (
  for /f "tokens=1,2 delims==" %%A in ("%%V") do (
    echo   "%%A": "%%B", >> %OUT%
  )
)
echo }; >> %OUT%

echo Generated %OUT%
