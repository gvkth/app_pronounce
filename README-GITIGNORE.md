# Hướng dẫn xử lý file đã commit trước khi có .gitignore

## Vấn đề

Nếu bạn đã commit các file (như `build/`, `.idea/`, `local.properties`, v.v.) vào Git **trước khi** tạo file `.gitignore`, thì `.gitignore` sẽ không có tác dụng với những file đó. Git vẫn tiếp tục track những file đã được commit.

## Giải pháp

Cần xóa các file đó khỏi Git index (nhưng giữ lại trên máy tính của bạn).

### Cách 1: Sử dụng script tự động (Khuyến nghị)

**QUAN TRỌNG:** Đóng tất cả ứng dụng liên quan đến Git trước khi chạy script (Android Studio, VS Code, Git GUI, etc.)

#### Trên Windows (PowerShell):
```powershell
# Nếu gặp lỗi lock file, đóng Android Studio/IDE trước, sau đó:
.\fix-gitignore.ps1
```

#### Trên Linux/Mac (Bash):
```bash
chmod +x remove-tracked-files.sh
./remove-tracked-files.sh
```

**Nếu gặp lỗi "index.lock":**
- Đóng tất cả ứng dụng đang sử dụng Git (Android Studio, VS Code, etc.)
- Xóa file lock thủ công: `rm .git/index.lock` (Linux/Mac) hoặc xóa file `.git/index.lock` trong Windows Explorer
- Chạy lại script

### Cách 2: Thực hiện thủ công

Chạy các lệnh sau trong terminal:

```bash
# Xóa các thư mục build
git rm --cached -r build/
git rm --cached -r .gradle/
git rm --cached -r app/build/

# Xóa các file Android Studio
git rm --cached -r .idea/
git rm --cached *.iml

# Xóa local.properties
git rm --cached local.properties

# Xóa các file APK/AAB nếu có
git rm --cached *.apk
git rm --cached *.aab

# Xóa các file khác (tùy chọn)
git rm --cached -r captures/
git rm --cached -r .externalNativeBuild/
git rm --cached *.log
```

### Cách 3: Xóa tất cả và áp dụng lại .gitignore

Nếu bạn muốn xóa tất cả các file đã track và áp dụng lại `.gitignore`:

```bash
# Xóa tất cả các file khỏi Git index (KHÔNG xóa trên máy tính)
git rm -r --cached .

# Thêm lại tất cả (lúc này .gitignore sẽ có tác dụng)
git add .

# Commit
git commit -m "Remove tracked files, apply .gitignore"
```

## Sau khi chạy script

1. **Kiểm tra các thay đổi:**
   ```bash
   git status
   ```

2. **Commit các thay đổi:**
   ```bash
   git commit -m "Remove tracked files, add .gitignore"
   ```

3. **Push lên remote (nếu cần):**
   ```bash
   git push
   ```

## Lưu ý quan trọng

- ✅ Các file sẽ **KHÔNG bị xóa** khỏi máy tính của bạn
- ✅ Chỉ xóa khỏi Git index (ngừng track)
- ✅ Từ giờ `.gitignore` sẽ có tác dụng với các file này
- ⚠️ Nếu bạn đã push lên remote, các file đó vẫn còn trong lịch sử Git
- ⚠️ Nếu muốn xóa hoàn toàn khỏi lịch sử Git, cần dùng `git filter-branch` hoặc `git filter-repo` (cẩn thận!)

## Xóa khỏi lịch sử Git (Nâng cao)

Nếu bạn muốn xóa hoàn toàn các file khỏi lịch sử Git (ví dụ: file nhạy cảm như keystore):

```bash
# Cài đặt git-filter-repo (nếu chưa có)
pip install git-filter-repo

# Xóa file khỏi toàn bộ lịch sử
git filter-repo --path file-to-remove --invert-paths

# Force push (CẨN THẬN!)
git push origin --force --all
```

**Cảnh báo:** Thao tác này sẽ thay đổi lịch sử Git và có thể ảnh hưởng đến các thành viên khác trong team!
