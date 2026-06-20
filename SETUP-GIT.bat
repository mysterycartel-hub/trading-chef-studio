@echo off
echo ============================================
echo  Trading Chef Studio - Git Setup
echo ============================================
echo.

cd /d "%~dp0"

echo [1/4] Initializing git repo...
git init
git branch -m main

echo.
echo [2/4] Staging all files...
git add .

echo.
echo [3/4] Making first commit...
git commit -m "Initial commit: Trading Chef Studio - Remotion projects + Pine Script"

echo.
echo [4/4] Done! Your repo is ready.
echo.
echo Next steps:
echo  - Push to GitHub:  git remote add origin YOUR_GITHUB_URL
echo                     git push -u origin main
echo  - To start working on the video project:
echo      cd trading-chef-remotion-os-v2
echo      npm install
echo      npx remotion studio
echo.
pause
