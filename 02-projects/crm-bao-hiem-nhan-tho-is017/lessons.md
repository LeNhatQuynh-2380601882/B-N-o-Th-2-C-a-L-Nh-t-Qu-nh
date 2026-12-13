# Bài học & lỗi đã gặp: Hệ thống CRM Bảo hiểm Nhân thọ (IS017)

_(Chưa ghi nhận lỗi kỹ thuật cụ thể trong cuộc trò chuyện trích xuất `[2026-11-29 | gemini | crm-bao-hiem-nhan-tho-is017]`.)_

- **Lỗi `ambiguous column name: SoDienThoai` khi JOIN kiểm tra trùng Lead:** Khi JOIN `KHACH_HANG_TIEM_NANG l` với `NHAN_VIEN nv`, cả 2 bảng đều có cột `SoDienThoai` và `Email` → luôn chỉ định rõ bí danh bảng (`l.SoDienThoai`, `l.Email`). Phát hiện sớm nhờ bộ test tự động AC-01..AC-11 `[2026-12-13 | antigravity | crm-bao-hiem-nhan-tho-is017]`.
- **Lỗi `schannel: SEC_E_UNTRUSTED_ROOT` khi `git push` trên Windows:** Khi Git dùng `http.sslbackend=schannel` gặp lỗi chứng chỉ gốc, dùng `git -c http.sslBackend=openssl push` để dùng CA bundle của Git OpenSSL (vẫn giữ xác thực TLS chuẩn) `[2026-12-13 | antigravity | crm-bao-hiem-nhan-tho-is017]`.
