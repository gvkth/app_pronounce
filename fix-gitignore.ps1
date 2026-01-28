# Script để fix .gitignore sau khi đã commit các file không mong muốn
# Chạy script này sau khi đã đóng tất cả ứng dụng liên quan đến Git (Android Studio, VS Code, etc.)

Write-Host "Fixing .gitignore..." -ForegroundColor Yellow
Write-Host ""

# Xóa lock file nếu có
if (Test-Path .git/index.lock) {
    Write-Host "Removing Git lock file..." -ForegroundColor Cyan
    Remove-Item .git/index.lock -Force -ErrorAction SilentlyContinue
}

# Unstage tất cả các file
Write-Host "Unstaging all files..." -ForegroundColor Cyan
git reset

# Xóa các file build và IDE khỏi Git index
Write-Host "Removing build and IDE files from Git index..." -ForegroundColor Cyan

# Build directories
git rm --cached -r build/ 2>$null
git rm --cached -r .gradle/ 2>$null
git rm --cached -r app/build/ 2>$null
git rm --cached -r app/.gradle/ 2>$null

# Android Studio / IntelliJ IDEA
git rm --cached -r .idea/ 2>$null
git rm --cached *.iml 2>$null

# Local properties
git rm --cached local.properties 2>$null

# Generated files
git rm --cached -r bin/ 2>$null
git rm --cached -r gen/ 2>$null
git rm --cached -r out/ 2>$null
git rm --cached -r release/ 2>$null
git rm --cached -r app/release/ 2>$null
git rm --cached -r app/debug/ 2>$null
git rm --cached -r app/profile/ 2>$null

# Native build
git rm --cached -r .externalNativeBuild/ 2>$null
git rm --cached -r .cxx/ 2>$null
git rm --cached -r obj/ 2>$null

# Captures
git rm --cached -r captures/ 2>$null

# APK/AAB files
git rm --cached *.apk 2>$null
git rm --cached *.aab 2>$null
git rm --cached *.aar 2>$null
git rm --cached *.ap_ 2>$null

# Log files
git rm --cached *.log 2>$null

# Keystore files
git rm --cached *.jks 2>$null
git rm --cached *.keystore 2>$null

# Google services
git rm --cached google-services.json 2>$null

# Output metadata
git rm --cached output-metadata.json 2>$null

# Profiling files
git rm --cached *.hprof 2>$null

# System files
git rm --cached .DS_Store 2>$null
git rm --cached Thumbs.db 2>$null
git rm --cached Desktop.ini 2>$null

Write-Host ""
Write-Host "Done! Checking status..." -ForegroundColor Green
Write-Host ""
git status --short | Select-Object -First 20

Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "1. Review changes: git status" -ForegroundColor Cyan
Write-Host "2. Add only source files: git add app/src/ app/build.gradle.kts build.gradle.kts settings.gradle.kts gradle.properties .gitignore README.md" -ForegroundColor Cyan
Write-Host "3. Commit: git commit -m 'Initial commit with proper .gitignore'" -ForegroundColor Cyan
