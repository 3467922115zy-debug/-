@echo off
chcp 65001 >nul
title 一键部署到 Vercel

echo.
echo ========================================
echo    🚀 一键部署到 Vercel
echo ========================================
echo.
echo 这将把您的应用部署到云端，获得：
echo   ✅ 免费 HTTPS 支持
echo   ✅ 摄像头权限正常工作
echo   ✅ 全球访问，无需局域网
echo   ✅ 无需电脑保持开机
echo.
echo ========================================
echo.

REM 检查 Node.js
node -v >nul 2>&1
if errorlevel 1 (
    echo ❌ 错误：未检测到 Node.js
    echo.
    echo 请先安装 Node.js：https://nodejs.org/
    pause
    exit
)

echo [1/4] 检查 Node.js... ✓
echo.

REM 检查 Vercel CLI 是否安装
vercel --version >nul 2>&1
if errorlevel 1 (
    echo [2/4] 安装 Vercel CLI...
    echo.
    call npm install -g vercel
    if errorlevel 1 (
        echo.
        echo ❌ 安装失败，请手动运行：
        echo    npm install -g vercel
        pause
        exit
    )
) else (
    echo [2/4] Vercel CLI 已安装 ✓
)

echo.
echo [3/4] 准备部署...
echo.
echo 📝 接下来会要求您：
echo    1. 登录 Vercel（可使用 GitHub 账号）
echo    2. 回答几个配置问题（直接回车使用默认值即可）
echo.
pause

echo.
echo [4/4] 开始部署...
echo.
echo ========================================
echo.

REM 执行部署
call vercel

echo.
echo ========================================
echo.
echo 🎉 部署完成！
echo.
echo 📱 下一步：
echo    1. 复制上面显示的 HTTPS 链接
echo    2. 在手机浏览器打开该链接
echo    3. 允许摄像头权限
echo    4. 享受完整功能！
echo.
echo 💡 提示：可以将链接添加到主屏幕（PWA）
echo.
echo ========================================
echo.
pause

