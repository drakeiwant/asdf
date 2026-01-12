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

echo [1/2] npm install...
call npm install
if errorlevel 1 (
  echo.
  echo [ERROR] npm install 실패
  pause
  exit /b 1
)

echo.
echo [2/2] 개발서버 실행 (http://localhost:3000)
start "Nexus Automation Portal" http://localhost:3000
call npm run dev
