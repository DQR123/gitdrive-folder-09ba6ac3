@echo off
chcp 65001 >nul
title 云岭高铁 · 桌面沙盘
echo ============================================
echo   云岭高铁 · 桌面沙盘  一键启动
echo ============================================
echo.

where node >nul 2>nul
if errorlevel 1 (
  echo [!] 未检测到 Node.js。
  echo     请先安装 Node.js 18 或更高版本：https://nodejs.org/
  echo     安装完成后重新双击本文件即可。
  pause
  exit /b 1
)

for /f "delims=" %%v in ('node -v') do set NODEV=%%v
echo [√] 已检测到 Node.js %NODEV%

if not exist node_modules (
  echo [..] 首次运行，正在安装依赖（约 1-2 分钟）...
  call npm install --no-audit --no-fund
  if errorlevel 1 (
    echo [!] 依赖安装失败，请检查网络后重试。
    pause
    exit /b 1
  )
)

echo [√] 正在启动本地服务并打开浏览器...
echo     关闭本窗口即可停止沙盘。
call npm run dev
pause
