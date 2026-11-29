# Trạng thái hiện tại: Tam Thái Tử Sport (`tam-thai-tu-sport`)

> Cập nhật lần cuối: [2026-11-29 | antigravity]

## Đang làm

- Các tính năng cốt lõi (sản phẩm, giỏ hàng, thanh toán MoMo Sandbox, SignalR chat, Admin, tài liệu vấn đáp) đã hoàn chỉnh; còn 4 file `.cs` chỉnh sửa + 1 ảnh sản phẩm chưa commit ở working tree và một số gói NuGet (`AutoMapper`, `ClosedXML`, `MailKit`, `ImageSharp`) + cấu hình `Gemini` chưa gắn nghiệp vụ `[2026-11-29 | antigravity | tam-thai-tu-sport]`.

## Đã xong gần đây

- Phân tích toàn bộ kiến trúc & tổng hợp hồ sơ dự án vào Não Thứ 2.
- Tách riêng và push 2 repo khác trên ổ D (`du-an-100-ti`, `Thuc-Hanh-Lap-Trinh-Web`) thành công `[2026-11-29 | antigravity | tam-thai-tu-sport]`.

## Việc tiếp theo

1. Kiểm tra và commit/dọn các thay đổi còn lại ở working tree (bỏ `momo_debug.log` khỏi repo nếu không cần).
2. Tách các khóa nhạy cảm (`MoMoSettings`, `Gemini:ApiKey`, `ConnectionStrings`) khỏi `appsettings.json` sang `dotnet user-secrets` hoặc biến môi trường.
3. Gỡ bỏ hoặc hoàn thiện các package/middleware đang khai báo thừa (`ClosedXML`, `AutoMapper`, `MailKit`, `ImageSharp`, `Session`).

## Đang bị kẹt / cần Quỳnh quyết

- Quyết định có tích hợp prototype chat mã hóa Python hay giữ thuần SignalR, và dọn các NuGet thừa hay giữ lại.

## Lưu ý cho AI vào làm tiếp

- Không tự ý xóa comment `CHUYÊN ĐỀ PHẢN BIỆN` hoặc các ghi chú phục vụ vấn đáp.
- Không đẩy gộp các thư mục báo cáo/slide/video nặng lên Git nếu Quỳnh không chỉ định.
