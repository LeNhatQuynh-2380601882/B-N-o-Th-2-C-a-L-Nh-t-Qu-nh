# Bài học & lỗi đã gặp: Tam Thái Tử Sport (`tam-thai-tu-sport`)

### Lỗi `UnicodeEncodeError` (`cp1252`) khi chạy Python trên Windows
- **Ngày / AI:** [2026-11-29 | antigravity]
- **Nguyên nhân:** Console mặc định trên Windows dùng `cp1252` không in được tiếng Việt có dấu.
- **Cách phòng tránh:** Thêm `sys.stdout.reconfigure(encoding='utf-8')` ở đầu script Python, hoặc dùng PowerShell `ConvertFrom-Json` khi chỉ cần đọc JSON.

### Xử lý secret trong `appsettings.json` & file log debug
- **Ngày / AI:** [2026-11-29 | antigravity]
- **Triệu chứng:** `momo_debug.log` và các khóa `MoMoSettings`, `Gemini:ApiKey`, `ConnectionStrings` nằm trực tiếp trong thư mục gốc / `appsettings.json`.
- **Cách phòng tránh:** Tách secret sang `dotnet user-secrets` hoặc `.env` (kèm `.env.example`), loại trừ file log khỏi Git.

### Xung đột merge Git & phân tách repo trên ổ D
- **Ngày / AI:** [2026-11-29 | antigravity]
- **Cách phòng tránh:** Mỗi dự án một repo Private độc lập với `.gitignore` ngay từ đầu; nếu từng dùng token trong remote URL thì phải xóa ngay sau khi push.

### Lỗi `schannel: SEC_E_UNTRUSTED_ROOT` khi `git fetch`/`push` trên Windows
- **Ngày / AI:** [2026-12-17 | antigravity]
- **Triệu chứng:** Chạy `git fetch` hoặc `git push` tới GitHub báo lỗi `schannel: SEC_E_UNTRUSTED_ROOT (0x80090325)` do `D:/Git/etc/gitconfig` cấu hình `http.sslbackend=schannel`.
- **Cách sửa / phòng tránh:** Dùng `git -c http.sslBackend=openssl <lệnh>` khi thao tác với remote GitHub trên máy này.
