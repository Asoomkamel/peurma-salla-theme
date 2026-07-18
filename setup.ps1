# ==============================================
# Peurma Theme - PowerShell Setup Script (Windows)
# ==============================================
# Usage: .\setup.ps1
# Or:    pnpm run setup:windows

Write-Host ""
Write-Host "Peurma Theme - Peurma بيورما" -ForegroundColor Green
Write-Host "Salla Twilight Theme Setup (Windows)" -ForegroundColor Green
Write-Host "============================================" -ForegroundColor Green
Write-Host ""

# 1) Check Node.js
Write-Host "[1/4] Checking Node.js..." -ForegroundColor Cyan
try {
    $nodeVersion = node -v
    Write-Host "  Node.js: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "  ERROR: Node.js is not installed." -ForegroundColor Red
    Write-Host "  Please install Node.js v22.18.0 or >= 24.11.0 from https://nodejs.org" -ForegroundColor Yellow
    exit 1
}

# 2) Check pnpm
Write-Host "[2/4] Checking pnpm..." -ForegroundColor Cyan
try {
    $pnpmVersion = pnpm -v
    Write-Host "  pnpm: $pnpmVersion" -ForegroundColor Green
} catch {
    Write-Host "  pnpm not found. Installing pnpm globally..." -ForegroundColor Yellow
    npm install -g pnpm
    $pnpmVersion = pnpm -v
    Write-Host "  pnpm installed: $pnpmVersion" -ForegroundColor Green
}

# 3) Check Salla CLI
Write-Host "[3/4] Checking Salla CLI..." -ForegroundColor Cyan
try {
    $sallaVersion = salla --version
    Write-Host "  Salla CLI: $sallaVersion" -ForegroundColor Green
} catch {
    Write-Host "  Salla CLI not found. Installing Salla CLI globally..." -ForegroundColor Yellow
    npm install -g @salla.sa/cli
    Write-Host "  Salla CLI installed." -ForegroundColor Green
}

# 4) Install dependencies
Write-Host "[4/4] Installing project dependencies..." -ForegroundColor Cyan
pnpm install

# 5) Build theme
Write-Host ""
Write-Host "Building theme (development)..." -ForegroundColor Cyan
pnpm run development
if ($LASTEXITCODE -ne 0) {
    Write-Host "Build failed. Please check the errors above." -ForegroundColor Red
} else {
    Write-Host "Build successful." -ForegroundColor Green
}

# 6) Done
Write-Host ""
Write-Host "============================================" -ForegroundColor Green
Write-Host "  Setup Complete!" -ForegroundColor Green
Write-Host "============================================" -ForegroundColor Green
Write-Host ""
Write-Host "Next Steps:" -ForegroundColor Yellow
Write-Host "  1. Run: salla login" -ForegroundColor White
Write-Host "  2. Run: pnpm run watch   (to auto-rebuild on changes)" -ForegroundColor White
Write-Host "  3. Run: pnpm run salla:preview   (to preview the theme)" -ForegroundColor White
Write-Host ""
Write-Host "Tip: Open this folder in VSCode by typing: code ." -ForegroundColor Cyan
Write-Host ""
