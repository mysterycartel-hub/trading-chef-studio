@echo off
echo ============================================
echo  Trading Chef Studio - GitHub Push Setup
echo ============================================
echo.

cd /d "%~dp0"

echo [Step 1] Resetting git config...
echo [core] > .git\config
echo 	repositoryformatversion = 0 >> .git\config
echo 	filemode = false >> .git\config
echo 	bare = false >> .git\config
echo 	logallrefupdates = true >> .git\config
echo [user] >> .git\config
echo 	name = Maurice Scott >> .git\config
echo 	email = mysterycartel@gmail.com >> .git\config

echo.
echo [Step 2] Staging all files...
git add .

echo.
echo [Step 3] Making initial commit...
git commit -m "Initial commit: Trading Chef Studio - Remotion engine, Pine Script, CLAUDE.md"

echo.
echo [Step 4] Setting branch to main...
git branch -M main

echo.
echo ============================================
echo  NEXT: Create the GitHub repo first
echo ============================================
echo.
echo  Option A - GitHub CLI (fastest):
echo    gh repo create mysterycartelhub/trading-chef-studio --public --source=. --push
echo.
echo  Option B - Manual:
echo    1. Go to github.com/new
echo    2. Name it: trading-chef-studio
echo    3. DO NOT add README or .gitignore (repo already has files)
echo    4. Copy the repo URL, then run:
echo       git remote add origin https://github.com/mysterycartelhub/trading-chef-studio.git
echo       git push -u origin main
echo.

set /p choice="Do you have GitHub CLI installed? (y/n): "
if /i "%choice%"=="y" (
    echo.
    echo Running GitHub CLI push...
    gh repo create mysterycartelhub/trading-chef-studio --public --source=. --remote=origin --push
    echo.
    echo Done! Repo is live at:
    echo https://github.com/mysterycartelhub/trading-chef-studio
) else (
    echo.
    echo Skipping auto-push. Follow Option B above to push manually.
)

echo.
pause
