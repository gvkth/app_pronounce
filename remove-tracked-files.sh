#!/bin/bash
# Script để xóa các file đã commit khỏi Git index
# Chạy script này sau khi đã tạo file .gitignore

echo "Đang xóa các file đã commit khỏi Git index..."
echo "Các file này sẽ được giữ lại trên máy tính của bạn"
echo ""

# Xóa các file và thư mục đã được track khỏi Git index
# Các file này sẽ vẫn tồn tại trên local nhưng không còn được Git track

# Build files
git rm --cached -r build/ 2>/dev/null
git rm --cached -r .gradle/ 2>/dev/null
git rm --cached -r app/build/ 2>/dev/null
git rm --cached -r app/.gradle/ 2>/dev/null

# Android Studio files
git rm --cached -r .idea/ 2>/dev/null
git rm --cached *.iml 2>/dev/null

# Local properties
git rm --cached local.properties 2>/dev/null

# Generated files
git rm --cached -r bin/ 2>/dev/null
git rm --cached -r gen/ 2>/dev/null
git rm --cached -r out/ 2>/dev/null
git rm --cached -r release/ 2>/dev/null
git rm --cached -r app/release/ 2>/dev/null
git rm --cached -r app/debug/ 2>/dev/null
git rm --cached -r app/profile/ 2>/dev/null

# Native build
git rm --cached -r .externalNativeBuild/ 2>/dev/null
git rm --cached -r .cxx/ 2>/dev/null
git rm --cached -r obj/ 2>/dev/null

# Captures
git rm --cached -r captures/ 2>/dev/null

# APK/AAB files
git rm --cached *.apk 2>/dev/null
git rm --cached *.aab 2>/dev/null
git rm --cached *.aar 2>/dev/null
git rm --cached *.ap_ 2>/dev/null

# Log files
git rm --cached *.log 2>/dev/null

# Keystore files (nếu có)
git rm --cached *.jks 2>/dev/null
git rm --cached *.keystore 2>/dev/null

# Google services (nếu có)
git rm --cached google-services.json 2>/dev/null

# Output metadata
git rm --cached output-metadata.json 2>/dev/null

# Profiling files
git rm --cached *.hprof 2>/dev/null

# System files
git rm --cached .DS_Store 2>/dev/null
git rm --cached Thumbs.db 2>/dev/null
git rm --cached Desktop.ini 2>/dev/null

echo ""
echo "Hoàn tất! Các file đã được xóa khỏi Git index."
echo ""
echo "Bước tiếp theo:"
echo "1. Kiểm tra các thay đổi: git status"
echo "2. Commit các thay đổi: git commit -m 'Remove tracked files, add .gitignore'"
echo ""
echo "Lưu ý: Các file này vẫn tồn tại trên máy tính của bạn, chỉ không còn được Git track nữa."
