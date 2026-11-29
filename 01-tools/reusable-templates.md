# Mẫu tái sử dụng cho dự án mới

> Tổng hợp các chuẩn đã kiểm chứng từ các dự án của Quỳnh để áp dụng nhanh cho dự án sau.

## 1. Quy trình Git nhóm (`CONTRIBUTING.md`)

Áp dụng từ dự án `ten-app` `[2026-11-29 | antigravity | ten-app]`:
- Tên repo GitHub: **chỉ dùng chữ ASCII không dấu**, `kebab-case` hoặc `snake_case`.
- Cấu hình Git cá nhân: `user.name` theo dạng `<MSSV>_<HoVaTenKhôngDấu>`.
- Tạo **Issue** trước khi code (mỗi Issue chỉ gán 1 người).
- Rẽ nhánh từ `main`: `feature/<MSSV>-issue-<Số>-<Tên_ngắn>` hoặc `fix/<MSSV>-issue-<Số>-<Tên_ngắn>`.
- Khóa nhánh `main`, không đẩy thẳng lên `main`.
- Commit theo **Conventional Commits**: `feat:`, `fix:`, `refactor:`, `docs:`.
- Pull Request phải có mô tả chi tiết, ảnh chụp màn hình / GIF chạy thực tế và tối thiểu 1 thành viên Approve.
- Cập nhật bảng đóng góp trong `README.md`.

## 2. Quy tắc `.gitignore` chuẩn theo stack

### Chung & Bảo mật (bắt buộc mọi repo)
```gitignore
.env
.env.*
!.env.example
*.key
*.pem
secrets/
credentials*
.vscode/
.idea/
.DS_Store
Thumbs.db
```

### Bổ sung cho Flutter / Android / iOS (`ten-app`)
```gitignore
*.apk
*.aab
*.ipa
*.jar
*.zip
android/.gradle/
android/local.properties
android/key.properties
key.properties
*.jks
*.keystore
ios/Pods/
ios/.symlinks/
**/Flutter/ephemeral/
```

### Bổ sung cho .NET / Visual Studio (`tam-thai-tu-sport`)
```gitignore
.vs/
bin/
obj/
packages/
*.user
*.log
*.zip
*.rar
```

## 3. Lưu ý script Python trên Windows

Thêm 2 dòng này ở đầu script nếu in/đọc tiếng Việt trên Windows:
```python
import sys
sys.stdout.reconfigure(encoding="utf-8")
```
`[2026-11-29 | antigravity | tam-thai-tu-sport]`
