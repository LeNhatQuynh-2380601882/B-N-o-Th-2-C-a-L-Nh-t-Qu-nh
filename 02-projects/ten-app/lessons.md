# Bài học & lỗi đã gặp: Đồ án Lập trình trên thiết bị di động (`ten-app`)

### Đặt tên repo GitHub bằng tiếng Việt có dấu
- **Ngày / AI:** [2026-11-25 | antigravity]
- **Triệu chứng:** Tạo repo tên `ĐỒ ÁN LẬP TRÌNH DI ĐỘNG` khiến GitHub chuyển URL thành `-N-L-P-TR-NH-DI-NG`.
- **Cách phòng tránh:** Luôn đặt tên repo GitHub bằng chữ ASCII không dấu dạng `kebab-case` hoặc `snake_case`.

### Xác thực GitHub an toàn (không gửi mật khẩu vào chat)
- **Ngày / AI:** [2026-11-25 | antigravity]
- **Triệu chứng:** Từng gửi tài khoản/mật khẩu vào khung chat và bị sandbox chặn mạng khi push.
- **Cách phòng tránh:** Tự tạo repo trống và đăng nhập qua trình duyệt/OAuth (`Git Credential Manager` hoặc `gh auth login`); không bao giờ gửi mật khẩu/token vào chat (đổi mật khẩu ngay nếu lỡ lộ).

### Thành viên clone nhầm bối cảnh Giữa kỳ vào repo Cuối kỳ
- **Ngày / AI:** [2026-11-25 | antigravity]
- **Triệu chứng:** Thành viên vừa clone repo cuối kỳ đã chuẩn bị dùng AI sinh code Google ML Kit (bài giữa kỳ) vào trong đó.
- **Cách phòng tránh:** Tuyên bố rõ ranh giới repo Giữa kỳ vs Cuối kỳ ngay từ đầu và chốt cấu trúc thư mục `lib/` trước khi chia nhánh.
