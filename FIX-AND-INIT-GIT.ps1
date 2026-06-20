# Trading Chef Studio — Fix Git + Init Fresh
# Double-click this file or right-click > Run with PowerShell

$studioPath = "C:\Users\Maurice\Downloads\Brand Assets\TRADING CHEF UNIVERSE\trading-chef-studio"
Set-Location $studioPath

Write-Host "============================================" -ForegroundColor Cyan
Write-Host " Trading Chef Studio - Git Fix & Init" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan

# Step 1: Delete corrupted .git
Write-Host "`n[1/4] Removing corrupted .git folder..." -ForegroundColor Yellow
if (Test-Path ".git") {
    Remove-Item -Recurse -Force ".git" -ErrorAction SilentlyContinue
    # Force delete any locked files
    cmd /c "rmdir /s /q `".git`"" 2>$null
    Write-Host "  Done." -ForegroundColor Green
} else {
    Write-Host "  No .git found, skipping." -ForegroundColor Gray
}

# Step 2: Fresh init
Write-Host "`n[2/4] Initializing fresh git repo..." -ForegroundColor Yellow
git init
git checkout -b main 2>$null
if ($LASTEXITCODE -ne 0) { git branch -M main }
git config user.name "Maurice Scott"
git config user.email "mysterycartel@gmail.com"
Write-Host "  Done." -ForegroundColor Green

# Step 3: Stage and commit
Write-Host "`n[3/4] Staging all files..." -ForegroundColor Yellow
git add .
git commit -m "Initial commit: Trading Chef Studio - Remotion engine, Pine Script, CLAUDE.md, mysterycartel-stack"
Write-Host "  Done." -ForegroundColor Green

# Step 4: Instructions for GitHub push
Write-Host "`n[4/4] Repo is ready locally!" -ForegroundColor Green
Write-Host "`n============================================" -ForegroundColor Cyan
Write-Host " NEXT: Go to github.com/new and create:" -ForegroundColor White
Write-Host "   Name: trading-chef-studio" -ForegroundColor Yellow
Write-Host "   Owner: mysterycartelhub" -ForegroundColor Yellow
Write-Host "   Visibility: Public" -ForegroundColor Yellow
Write-Host "   DO NOT add README or .gitignore" -ForegroundColor Red
Write-Host "`n Then paste this in PowerShell:" -ForegroundColor White
Write-Host '   git remote add origin https://github.com/mysterycartelhub/trading-chef-studio.git' -ForegroundColor Cyan
Write-Host '   git push -u origin main' -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan

Read-Host "`nPress Enter to close"
