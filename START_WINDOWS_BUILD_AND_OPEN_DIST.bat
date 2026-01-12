@echo off
setlocal
cd /d "%~dp0"

where node >nul 2>nul || (
  echo [ERROR] Node.js가 설치되어 있지 않습니다.
  echo 1) https://nodejs.org 에서 LTS 설치
  echo 2) 터미널/탐색기 재시작 후 다시 실행
  pause
  exit /b 1
)

echo [1/3] npm install...
call npm install
if errorlevel 1 (
  echo.
  echo [ERROR] npm install 실패
  pause
  exit /b 1
)

echo.
echo [2/3] 빌드 생성 (dist/)...
call npm run build
if errorlevel 1 (
  echo.
  echo [ERROR] npm run build 실패
  pause
  exit /b 1
)

echo.
echo [3/3] dist/index.html 열기...
start "Nexus Automation Portal (dist)" "%cd%\dist\index.html"
echo.
echo NOTE: dist/index.html은 더블클릭으로도 열 수 있습니다.
pause
