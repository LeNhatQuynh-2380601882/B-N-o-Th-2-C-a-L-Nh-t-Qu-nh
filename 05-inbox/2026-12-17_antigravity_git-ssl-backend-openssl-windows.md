# Đề xuất: Ghi nhận workaround `http.sslBackend=openssl` cho Git trên Windows

- **Ngày / AI / Dự án:** [2026-12-17 | antigravity | global]
- **Loại:** công-cụ / quy-tắc
- **File đích đề xuất cập nhật:** `01-tools/tools.md`

## Nội dung đề xuất

Thêm vào mục **Ghi chú môi trường** trong `01-tools/tools.md`:
- `D:/Git/etc/gitconfig` hiện đặt `http.sslbackend=schannel`; nếu `git fetch` / `git push` gặp lỗi `schannel: SEC_E_UNTRUSTED_ROOT (0x80090325)`, chạy kèm `-c http.sslBackend=openssl` (ví dụ `git -c http.sslBackend=openssl push origin main`).

## Bằng chứng / lý do

- Đã gặp trực tiếp lỗi `schannel: SEC_E_UNTRUSTED_ROOT (0x80090325)` khi chạy `git fetch` trên cả 2 repo `nao-thu-2` và `TamThaiTuSport` ngày `2026-12-17`; kiểm chứng dùng `git -c http.sslBackend=openssl` kết nối GitHub thành công.

## Mức chắc chắn

- [x] Quan sát trực tiếp trong terminal của Quỳnh (cần Quỳnh duyệt trước khi đưa vào `01-tools/tools.md`)