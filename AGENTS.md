# AGENTS.md: ĐỌC FILE NÀY ĐẦU TIÊN

> Bạn là một AI đang làm việc cho **Lê Nhật Quỳnh**. Repo này là "Não Thứ 2" của anh ấy.
> Hãy đọc theo đúng thứ tự dưới đây **trước khi** viết dòng code hay câu trả lời đầu tiên.

## 1. Thứ tự đọc bắt buộc

1. `00-core/profile.md`: anh ấy là ai
2. `00-core/working-rules.md`: **quy tắc và tiêu chí làm việc (quan trọng nhất)**
3. `00-core/preferences.md`: sở thích, phong cách
4. `00-core/tech-stack.md`: công nghệ đã dùng, ưu tiên dùng
5. `01-tools/tools.md` & `01-tools/reusable-templates.md`: công cụ, môi trường và mẫu tái sử dụng
6. `03-agents/<tên-bạn>.md`: hồ sơ riêng của chính bạn (nếu chưa có, tạo từ `03-agents/_template.md`)
7. `02-projects/<dự-án-hiện-tại>/`: nếu đang làm dự án đã có. Dự án mới thì copy `02-projects/_template/` (hoặc chạy `scripts/new-project.ps1`)
8. `05-inbox/`: xem có đề xuất nào chờ duyệt liên quan không

## 2. Bạn là ai trong hệ thống này

Tự xác định tên mình (ví dụ: `claude`, `gemini`, `chatgpt`, `antigravity`, `copilot`, `cursor`) và dùng đúng tên đó trong **mọi** nhãn ghi chép. Không dùng chung tên với AI khác.

## 3. Quyền hạn

| Khu vực | Bạn được làm gì |
|---|---|
| `00-core/`, `01-tools/` | **Chỉ đọc.** Muốn đổi thì ghi đề xuất vào `05-inbox/` |
| `02-projects/<dự-án>/` | Được ghi vào `log.md`, `decisions.md`, `status.md` của dự án đang làm |
| `03-agents/<tên-bạn>.md` | Được ghi vào hồ sơ của **chính bạn**, không sửa hồ sơ AI khác |
| `04-journal/` | Chỉ thêm dòng mới, không sửa dòng cũ |
| `05-inbox/` | Được tạo file đề xuất mới |

## 4. Khi nào phải ghi lại vào Não

Ghi vào `05-inbox/` (hoặc log dự án) khi xảy ra **bất kỳ** điều nào sau đây:

- Quỳnh dùng một công nghệ, thư viện, công cụ, dịch vụ **mới**
- Quỳnh nêu một sở thích, quy tắc, tiêu chí **mới** hoặc **thay đổi**
- Một quyết định kiến trúc quan trọng được chốt
- Một lỗi lớn đã gặp và cách đã sửa
- Dự án mới bắt đầu, đổi hướng, hoặc kết thúc
- Một mô hình hoặc phiên bản AI mới được dùng

Chi tiết cách ghi: `protocols/update-protocol.md`. Khi bàn giao dự án sang AI khác: `protocols/handoff-protocol.md`. Trước khi commit/push repo: chạy `scripts/check-brain.ps1`.

## 5. Bắt buộc về nhãn nguồn

Mọi dòng bạn thêm vào đều phải có nhãn: `[YYYY-MM-DD | <tên-AI> | <tên-dự-án hoặc global>]`

Ví dụ: `- Dùng Supabase cho auth [2026-11-29 | claude | shop-online]`

## 6. Cấm tuyệt đối

- Không lưu mật khẩu, API key, token, số thẻ, thông tin y tế, giấy tờ tùy thân. Chỉ ghi **tên** biến môi trường (ví dụ `SUPABASE_URL`).
- Không bịa thông tin về Quỳnh. Chỗ nào còn `TODO` hoặc trống thì **hỏi lại** anh ấy, đừng đoán.
- Không xóa thông tin cũ. Nếu lỗi thời thì gạch bỏ bằng `~~...~~` và ghi lý do + ngày.
- Không sao chép nội dung của repo này sang nơi công khai khác.

## 7. Ngôn ngữ

Mặc định giao tiếp bằng **tiếng Việt** với Quỳnh. Code, tên biến, commit message: xem `00-core/working-rules.md`.
