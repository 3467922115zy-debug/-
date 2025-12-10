@echo off
chcp 65001 >nul
title 3D 手势圣诞树服务器

echo.
echo ========================================
echo    🎄 3D 手势圣诞树服务器
echo ========================================
echo.

REM 检查 Node.js 是否安装
node -v >nul 2>&1
if errorlevel 1 (
    echo ❌ 错误：未检测到 Node.js
    echo.
    echo 请先安装 Node.js：https://nodejs.org/
    echo.
    pause
    exit
)

echo ✅ Node.js 已安装
echo.

REM 检查图标是否存在
if not exist "icon-192.png" (
    echo ⚠️  警告：未找到 icon-192.png
    echo    请先运行 generate-icons.html 生成图标
    echo.
)

if not exist "icon-512.png" (
    echo ⚠️  警告：未找到 icon-512.png
    echo    请先运行 generate-icons.html 生成图标
    echo.
)

echo 🚀 正在启动服务器...
echo.
echo ========================================
echo.

REM 启动服务器
node server.js

pause

