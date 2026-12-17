# Bài học & lỗi đã gặp: Co Tuong Online (MAN104)

> Ghi lỗi lớn và cách sửa để AI sau không lặp lại. Bài học dùng được cho mọi dự án thì đề xuất đưa lên `00-core/` qua `05-inbox/`.

### Lỗi `schannel: SEC_E_UNTRUSTED_ROOT` khi `git push` trên Windows
- **Ngày / AI:** [2026-12-12 | antigravity]
- **Triệu chứng:** Chạy `git push origin main` báo `fatal: unable to access ... schannel: SEC_E_UNTRUSTED_ROOT (0x80090325)`.
- **Nguyên nhân gốc:** Backend SSL mặc định của Git trên Windows (`schannel`) từ chối chuỗi chứng chỉ trong môi trường hiện tại.
- **Cách sửa:** Dùng backend OpenSSL đi kèm Git for Windows: `git -c http.sslBackend=openssl push origin <branch>` (vẫn giữ nguyên xác thực SSL, không tắt `sslVerify`).
- **Cách phòng tránh:** Nếu gặp lỗi `schannel` trên máy Windows này, chuyển sang `http.sslBackend=openssl` ngay thay vì tắt SSL verify.

---

### Cài app Jira Marketplace (GitHub for Atlassian) bị chặn quyền Site Admin
- **Ngày / AI:** [2026-12-12 | antigravity]
- **Triệu chứng:** Không thể bấm cài *GitHub for Atlassian* trên Jira, hệ thống báo *"Only site and Atlassian app admins can install Marketplace apps"*.
- **Nguyên nhân gốc:** Tài khoản thành viên thông thường (`jira-users`) không có quyền cài app ở cấp Site.
- **Cách sửa:** Nhờ Site Admin (Huy) cài app và cấp tạm quyền `jira-admins` để uỷ quyền OAuth sang GitHub, xong nhờ gỡ lại quyền cho gọn; kiểm tra kỹ tab *Development → Repositories* sau callback OAuth để chắc chắn đã bấm bước *Connect* cuối cùng.
- **Cách phòng tránh:** Kiểm tra quyền Site Admin sớm ngay khi nhận task tích hợp app Jira.

---

### Tên repo GitHub có dấu tiếng Việt bị biến dạng URL
- **Ngày / AI:** [2026-12-12 | antigravity]
- **Triệu chứng:** Repo đặt tên tiếng Việt có dấu bị GitHub đổi thành `C-T-ng-Online` khó đọc.
- **Nguyên nhân gốc:** GitHub thay mọi ký tự có dấu thành dấu gạch ngang `-`.
- **Cách sửa:** Giữ nguyên URL vì nhóm đã dùng chung, ghi rõ đường dẫn trong tài liệu.
- **Cách phòng tránh:** Luôn tuân thủ quy tắc trong `00-core/working-rules.md`: đặt tên repo GitHub hoàn toàn bằng ASCII không dấu (`co-tuong-online`).
