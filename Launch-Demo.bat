@echo off
setlocal
cd /d "%~dp0"

echo Starting the ChunkShift demo stack (proxy + worker A + worker B)...
if not exist "%~dp0runtime\worker-a\paper.jar" (
  echo First run: bootstrapping ^(downloads Paper, Velocity, plugins^)...
  powershell -ExecutionPolicy Bypass -File "%~dp0scripts\bootstrap.ps1"
)
powershell -ExecutionPolicy Bypass -File "%~dp0scripts\run-local.ps1" -NoWait

echo.
echo Dashboard:  http://127.0.0.1:8080/
echo Status:     powershell -ExecutionPolicy Bypass -File scripts\status.ps1
echo Stop:       powershell -ExecutionPolicy Bypass -File scripts\stop-all.ps1
echo Players:    connect Minecraft 1.21.11 to this machine's IP on port 25565
echo.
pause
