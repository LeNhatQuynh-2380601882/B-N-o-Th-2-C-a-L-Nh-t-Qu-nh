# Trạng thái hiện tại: Tam Thái Tử Sport (`tam-thai-tu-sport`)

> Cập nhật lần cuối: [2026-12-17 | antigravity]

## Đang làm

- Các tính năng cốt lõi (sản phẩm, giỏ hàng, thanh toán MoMo Sandbox, SignalR chat, Admin, tài liệu vấn đáp) đã hoạt động; một số gói NuGet (`AutoMapper`, `ClosedXML`, `MailKit`, `ImageSharp`), middleware `Session` và cấu hình `Gemini` khai báo sẵn nhưng chưa gắn nghiệp vụ `[2026-12-17 | antigravity | tam-thai-tu-sport]`.
- Trạng thái Git local vs remote: nhánh local `main` (`27ce828`, 2026-06-23) đang đi trước `origin/main` (`5ebb7e5`, 2026-06-19) **2 commit** (`c4f0819`, `27ce828`); ngoài ra trên `origin` có thêm nhánh `lại` và `master` `[2026-12-17 | antigravity | tam-thai-tu-sport]`.
- Working tree local còn 4 file `.cs` chưa commit (bổ sung comment `CHUYÊN ĐỀ PHẢN BIỆN` trong `Areas/Admin/Controllers/ChatController.cs`, `Controllers/CartController.cs`, `Controllers/PaymentController.cs`, `Services/MoMoService.cs`) và 1 ảnh sản phẩm mới chưa track (`wwwroot/uploads/products/e46d345a-6b7b-4ff8-860d-e3af12d9a07b.jpg`) `[2026-12-17 | antigravity | tam-thai-tu-sport]`.

## Đã xong gần đây

- Đối soát trực tiếp codebase, `.gitignore`, trạng thái branch local vs `origin/main` của `TamThaiTuSport` và đồng bộ đầy đủ cấu trúc thư mục + trạng thái thực tế vào Não Thứ 2 `[2026-12-17 | antigravity | tam-thai-tu-sport]`.
- Phân tích toàn bộ kiến trúc & tổng hợp hồ sơ dự án vào Não Thứ 2; tách riêng và push 2 repo khác trên ổ D (`du-an-100-ti`, `Thuc-Hanh-Lap-Trinh-Web`) thành công `[2026-11-29 | antigravity | tam-thai-tu-sport]`.

## Việc tiếp theo

1. Quyết định có commit 4 file comment `CHUYÊN ĐỀ PHẢN BIỆN` + ảnh mới rồi đẩy 2 commit đang chờ ở local `main` lên `origin/main` hay không (lưu ý `momo_debug.log` đã được `.gitignore` loại trừ sẵn).
2. Tách các khóa nhạy cảm (`MoMoSettings`, `Gemini:ApiKey`, `ConnectionStrings`) khỏi `appsettings.json` (hiện file này đang được Git theo dõi) sang `dotnet user-secrets` hoặc biến môi trường.
3. Gỡ bỏ hoặc hoàn thiện các package/middleware đang khai báo thừa (`ClosedXML`, `AutoMapper`, `MailKit`, `ImageSharp`, `Session`).

## Đang bị kẹt / cần Quỳnh quyết

- Quyết định có tích hợp prototype chat mã hóa Python (`chat người dung với admin/`) hay giữ thuần SignalR, và dọn các NuGet thừa hay giữ lại.
- Quyết định giữ hay dọn 2 nhánh cũ `lại` / `master` trên remote `WebTheThaoTongHop.git` sau khi đồng bộ `main`.

## Lưu ý cho AI vào làm tiếp

- Không tự ý xóa comment `CHUYÊN ĐỀ PHẢN BIỆN` hoặc các ghi chú phục vụ vấn đáp (`file.txt`, `gợi_ý_vấn_đáp_code.txt`).
- Không đẩy gộp các thư mục báo cáo/slide/video nặng lên Git nếu Quỳnh không chỉ định.
- Trên máy Windows này, khi `git fetch`/`git push` gặp `schannel: SEC_E_UNTRUSTED_ROOT`, dùng `git -c http.sslBackend=openssl <lệnh>` thay vì chỉnh sửa bừa lịch sử Git.