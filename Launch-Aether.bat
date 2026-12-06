@echo off
setlocal
cd /d "%~dp0"

rem Find JDK 21: JAVA_HOME, a bundled jdk-21, Adoptium, or PATH.
set "JH="
if defined JAVA_HOME if exist "%JAVA_HOME%\bin\java.exe" set "JH=%JAVA_HOME%"
if not defined JH if exist "%~dp0jdk-21\bin\java.exe" set "JH=%~dp0jdk-21"
if not defined JH for /d %%D in ("C:\Program Files\Eclipse Adoptium\jdk-21*") do if exist "%%D\bin\java.exe" set "JH=%%D"
if not defined JH for /d %%D in ("C:\Program Files\Java\jdk-21*") do if exist "%%D\bin\java.exe" set "JH=%%D"
if defined JH (
  set "JAVA_HOME=%JH%"
  set "PATH=%JH%\bin;%PATH%"
)

echo Launching Aether...
if exist "%~dp0demo-app\build\install\Aether\bin\Aether.bat" (
  call "%~dp0demo-app\build\install\Aether\bin\Aether.bat"
) else (
  if not defined JH (
    echo Java 21 was not found. Install Temurin 21, or put a jdk-21 folder next to this file.
    pause
    exit /b 1
  )
  call "%~dp0gradlew.bat" :demo-app:run --console=plain
)
if errorlevel 1 pause
