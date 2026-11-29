# Quy trình bàn giao giữa các AI (Multi-AI Handoff)

Khi Quỳnh chuyển một dự án từ AI này sang AI khác (ví dụ: ChatGPT/Gemini lên ý tưởng/UML → Antigravity/Claude viết code), làm theo quy trình này để không mất ngữ cảnh và không đè công việc của nhau.

## 1. AI bàn giao (trước khi dừng)

Ghi đủ 4 mục sau vào `02-projects/<dự-án>/status.md`:
1. **Đã xong gần đây:** Liệt kê rõ file/module/bước đã hoàn thành.
2. **Việc tiếp theo:** Ghi 1–3 bước kế tiếp theo thứ tự.
3. **Đang bị kẹt / cần Quỳnh quyết:** Ghi rõ điểm chưa chốt.
4. **Lưu ý cho AI vào làm tiếp:** Ghi cảnh báo quan trọng (ví dụ: không gộp với repo khác, chưa chốt concept nên chưa viết prompt, không xóa comment phản biện...).

Đồng thời ghi 1 dòng vào `02-projects/<dự-án>/log.md` và `03-agents/<tên-AI-cũ>.md`.

## 2. AI tiếp nhận (khi bắt đầu)

1. Đọc `AGENTS.md` → `00-core/` → `02-projects/<dự-án>/overview.md`, `status.md`, `decisions.md`.
2. **Không tự ý sửa** các dòng ghi nhận của AI trước trong `03-agents/<AI-khác>.md` hoặc xóa quyết định trong `decisions.md`.
3. Xác nhận ngắn gọn với Quỳnh trong 2–3 dòng: đang nhận lại từ AI nào, trạng thái hiện tại là gì, bước tiếp theo sẽ làm gì.

## 3. Phân vai khuyến nghị (dựa trên hồ sơ hiện có)

| Giai đoạn | AI phù hợp | Hồ sơ |
|---|---|---|
| Lên ý tưởng nội dung, storyboard, tiêu chí viral | `chatgpt` | `03-agents/chatgpt.md` |
| Phân tích thiết kế hệ thống (IDIC, UML, 3NF) | `gemini` | `03-agents/gemini.md` |
| Dựng khung kiến trúc, tài liệu quy chuẩn | `claude` | `03-agents/claude.md` |
| Lập trình thực chiến IDE, Git/GitHub, kiểm tra codebase | `antigravity` | `03-agents/antigravity.md` |
