# Quy trình cập nhật Não Thứ 2

## Vòng đời của một thông tin mới

```
AI phát hiện điều mới
        │
        ▼
Thuộc phạm vi 1 dự án?
   ├─ Có → ghi vào 02-projects/<dự-án>/log.md (+ decisions.md / lessons.md nếu cần)
   └─ Không (dùng cho mọi dự án) → tạo đề xuất ở 05-inbox/
        │
        ▼
Quỳnh duyệt → chuyển vào 00-core/ hoặc 01-tools/ → ghi 04-journal/CHANGELOG.md
```

## Khi bắt đầu phiên làm việc

1. Đọc theo thứ tự trong `AGENTS.md`
2. Nhắc lại cho Quỳnh 2-3 dòng: "Mình đã đọc Não Thứ 2, đang ở dự án X, trạng thái Y". Nếu thiếu thông tin thì hỏi.

## Khi kết thúc phiên làm việc

1. Cập nhật `status.md` của dự án
2. Thêm dòng vào `log.md` nếu có thay đổi lớn
3. Thêm đề xuất vào `05-inbox/` nếu có công nghệ, sở thích, quy tắc mới
4. Cập nhật bảng "Đóng góp theo dự án" trong `03-agents/<tên-bạn>.md`

## Thế nào là "thay đổi lớn" (đáng ghi)

- Thêm hoặc bỏ một công nghệ, thư viện, dịch vụ
- Đổi kiến trúc, đổi cơ sở dữ liệu, đổi cách deploy
- Sửa một lỗi nghiêm trọng hoặc mất thời gian
- Một tính năng hoàn chỉnh được hoàn thành
- Đổi hướng dự án

**Không ghi:** sửa lỗi chính tả, đổi tên biến nhỏ, chỉnh CSS vặt.

## Quy tắc nhãn nguồn

Mọi dòng thêm vào: `[YYYY-MM-DD | <tên-AI> | <dự-án hoặc global>]`

- Tên AI viết thường, đúng với `03-agents/README.md`
- Quỳnh tự ghi thì dùng `quynh`
- Thông tin chung cho mọi dự án dùng `global`

## Xử lý mâu thuẫn

- Thông tin mới mâu thuẫn thông tin cũ: **không xóa**. Gạch cũ `~~...~~`, thêm dòng mới kèm ngày và lý do.
- Hai AI ghi khác nhau về cùng một việc: ghi cả hai kèm nhãn nguồn và hỏi Quỳnh quyết.
- Quy tắc riêng của dự án ưu tiên hơn `00-core/` **chỉ trong dự án đó**.

## Bảo mật khi ghi

Trước khi ghi, kiểm tra: có mật khẩu, key, token, email riêng tư, số điện thoại, địa chỉ nhà không? Nếu có thì **bỏ đi**.
