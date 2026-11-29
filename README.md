# 🧠 NÃO THỨ 2 CỦA LÊ NHẬT QUỲNH

Kho tri thức cá nhân dùng chung cho **mọi AI** (Antigravity, Claude, Gemini, ChatGPT, Copilot, Cursor...) và **mọi dự án**.
Mục tiêu: không bao giờ phải giới thiệu lại bản thân mỗi lần mở dự án mới.

## Cách dùng nhanh

1. Tạo dự án mới → cho AI đọc repo này (`D:\Giới Thiệu Bản Thân\nao-thu-2` hoặc `https://github.com/LeNhatQuynh-2380601882/B-N-o-Th-2-C-a-L-Nh-t-Qu-nh.git`).
2. Câu mở đầu chuẩn cho bất kỳ AI nào (chi tiết trong `protocols/new-project-prompt.md`):
   > Hãy đọc `AGENTS.md` trong repo Não Thứ 2 của Lê Nhật Quỳnh trước khi làm bất cứ việc gì, rồi làm theo mọi quy tắc trong đó.
3. Khi làm xong, AI ghi lại điều mới học được theo `protocols/update-protocol.md` (hoặc bàn giao sang AI khác theo `protocols/handoff-protocol.md`).

## Cấu trúc

| Thư mục / file | Nội dung |
|---|---|
| `AGENTS.md` | Điểm vào duy nhất. Mọi AI đọc file này đầu tiên |
| `CLAUDE.md`, `GEMINI.md`, `.github/copilot-instructions.md` | File trỏ về `AGENTS.md` (mỗi AI tự nhận file riêng) |
| `00-core/` | Hồ sơ, sở thích, quy tắc làm việc, công nghệ: dữ liệu **gốc**, ít thay đổi |
| `01-tools/` | Công cụ, dịch vụ, môi trường & mẫu cấu hình tái sử dụng (không chứa mật khẩu) |
| `02-projects/` | Mỗi dự án 1 thư mục riêng: mô tả, trạng thái, quyết định, nhật ký, bài học |
| `03-agents/` | Mỗi AI 1 file riêng: AI đó làm gì, mạnh yếu ra sao, đã đóng góp gì |
| `04-journal/` | Nhật ký thay đổi lớn của chính bộ não |
| `05-inbox/` | AI đề xuất thông tin mới chờ Quỳnh duyệt (`_done/`, `_rejected/`) |
| `protocols/` | Quy trình đọc, ghi, bàn giao AI, trích xuất dự án, prompt mở đầu |
| `scripts/` | Script PowerShell tạo nhanh dự án mới (`new-project.ps1`) & kiểm tra bảo mật/TODO (`check-brain.ps1`) |

## Nguyên tắc vàng

- **Mọi dòng thông tin đều có nhãn nguồn**: `[YYYY-MM-DD | AI | dự án]`.
- **AI không tự sửa `00-core/`**. Muốn thay đổi thì ghi vào `05-inbox/`, Quỳnh duyệt.
- **Không bao giờ lưu mật khẩu, API key, token, email riêng tư**. Chỉ lưu *tên* biến môi trường.
- Thông tin sai hoặc lỗi thời thì gạch bỏ (`~~...~~`) và ghi lý do, không xóa im lặng.
