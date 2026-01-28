# Script để xóa các file đã commit khỏi Git index
# Chạy script này sau khi đã tạo file .gitignore

Write-Host "Đang xóa các file đã commit khỏi Git index..." -ForegroundColor Yellow
Write-Host "Các file này sẽ được giữ lại trên máy tính của bạn" -ForegroundColor Green
Write-Host ""

# Xóa các file và thư mục đã được track khỏi Git index
# Các file này sẽ vẫn tồn tại trên local nhưng không còn được Git track

# Build files
git rm --cached -r build/ 2>$null
git rm --cached -r .gradle/ 2>$null
git rm --cached -r app/build/ 2>$null
git rm --cached -r app/.gradle/ 2>$null

# Android Studio files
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

# Keystore files (nếu có)
git rm --cached *.jks 2>$null
git rm --cached *.keystore 2>$null

# Google services (nếu có)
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
Write-Host "Hoàn tất! Các file đã được xóa khỏi Git index." -ForegroundColor Green
Write-Host ""
Write-Host "Bước tiếp theo:" -ForegroundColor Yellow
Write-Host "1. Kiểm tra các thay đổi: git status" -ForegroundColor Cyan
Write-Host "2. Commit các thay đổi: git commit -m 'Remove tracked files, add .gitignore'" -ForegroundColor Cyan
Write-Host ""
Write-Host "Lưu ý: Các file này vẫn tồn tại trên máy tính của bạn, chỉ không còn được Git track nữa." -ForegroundColor Yellow
