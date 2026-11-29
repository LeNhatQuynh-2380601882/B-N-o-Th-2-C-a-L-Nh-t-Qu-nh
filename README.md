# 🧠 NÃO THỨ 2 CỦA LÊ NHẬT QUỲNH

> **DÀNH CHO AI:** Nếu Quỳnh gửi cho bạn link repo này và bảo đọc qua Bộ Não Thứ 2, hãy **đọc ngay [`AGENTS.md`](AGENTS.md)** (đặc biệt Mục 0) rồi đọc theo đúng thứ tự `00-core/` → `01-tools/` → `03-agents/<tên-bạn>.md` → `02-projects/` trước khi trả lời hay viết code.

Kho tri thức cá nhân dùng chung cho **mọi AI** (Antigravity, Claude, Gemini, ChatGPT, Copilot, Cursor...) và **mọi dự án**, giúp Quỳnh không bao giờ phải giới thiệu lại bản thân, sở thích, công nghệ hay quy tắc làm việc.

---

## Câu lệnh ngắn nhất khi mở dự án mới

Chỉ cần copy 2 dòng này dán cho bất kỳ AI nào (IDE hoặc Chat):

```text
Đọc qua Bộ Não Thứ 2 của tôi trước khi làm việc:
https://github.com/LeNhatQuynh-2380601882/B-N-o-Th-2-C-a-L-Nh-t-Qu-nh.git (local: D:\Giới Thiệu Bản Thân\nao-thu-2)
```

*(Nếu dùng Web AI như ChatGPT/Gemini/Claude không đọc được repo Private: chạy `.\scripts\export-context.ps1` trên máy, script sẽ tự copy bản tóm tắt chuẩn vào Clipboard để bạn `Ctrl+V` dán cho AI trong 1 giây.)*

## Cấu trúc

| Thư mục / file | Nội dung |
|---|---|
| [`AGENTS.md`](AGENTS.md) | **Điểm vào duy nhất.** Quy định tự động onboard, thứ tự đọc, quyền hạn & tự cập nhật |
| [`CLAUDE.md`](CLAUDE.md), [`GEMINI.md`](GEMINI.md), [`.github/copilot-instructions.md`](.github/copilot-instructions.md), [`.cursor/rules/second-brain.mdc`](.cursor/rules/second-brain.mdc) | File trỏ về `AGENTS.md` để từng AI tự nhận diện |
| `00-core/` | Hồ sơ, quy tắc làm việc, sở thích, công nghệ đã dùng/ưu tiên/đã bỏ |
| `01-tools/` | Công cụ, dịch vụ, môi trường & mẫu `.gitignore` / `CONTRIBUTING.md` tái sử dụng |
| `02-projects/` | Mỗi dự án 1 thư mục riêng: tổng quan, trạng thái, quyết định, nhật ký, bài học |
| `03-agents/` | Mỗi AI 1 file riêng (`antigravity`, `claude`, `gemini`, `chatgpt`, `copilot`, `cursor`) |
| `04-journal/` | Nhật ký thay đổi lớn của chính bộ não |
| `05-inbox/` | Hộp thư đề xuất thay đổi tri thức chung chờ Quỳnh duyệt (`_done/`, `_rejected/`) |
| `protocols/` | Quy trình cập nhật, bàn giao giữa các AI (`handoff`), trích xuất dự án, prompt mở đầu |
| `scripts/` | `new-project.ps1` (tạo nhanh dự án), `check-brain.ps1` (kiểm tra secret/TODO), `export-context.ps1` (copy ngữ cảnh cho Web AI) |

## Nguyên tắc vàng

- **Mọi dòng thông tin đều có nhãn nguồn**: `[YYYY-MM-DD | AI | dự án]`.
- **Phân tách tuyệt đối**: Mỗi AI chỉ sửa hồ sơ của chính mình; mỗi dự án chỉ nằm trong thư mục riêng.
- **Không bao giờ lưu mật khẩu, API key, token, email riêng tư**. Chỉ lưu *tên* biến môi trường.
- Thông tin lỗi thời thì gạch bỏ (`~~...~~`) và ghi lý do, không xóa im lặng.
