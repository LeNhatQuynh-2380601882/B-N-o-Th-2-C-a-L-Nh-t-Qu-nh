# Danh mục dự án

Mỗi dự án = **1 thư mục riêng** trong `02-projects/`, tên dạng `kebab-case` (ví dụ `tam-thai-tu-sport`).

## Cách tạo dự án mới

1. Copy thư mục `_template/` thành `02-projects/<tên-dự-án>/` (hoặc chạy `scripts/new-project.ps1 -Name <tên-dự-án>`)
2. Điền `overview.md` (hoặc nhờ AI hỏi Quỳnh rồi điền)
3. Thêm 1 dòng vào bảng dưới đây

## Bảng dự án

| Dự án | Trạng thái | Bắt đầu | Công nghệ chính | AI tham gia |
|---|---|---|---|---|
| [tam-thai-tu-sport](tam-thai-tu-sport/overview.md) | 🟢 | 2026-06-09 | ASP.NET Core 10.0 MVC, EF Core, SQL Server, SignalR, MoMo | `antigravity` |
| [ten-app](ten-app/overview.md) | 🟢 | 2026-11-25 | Flutter, Dart `^3.14.0`, Git/GitHub nhóm 5 người | `antigravity` |
| [crm-bao-hiem-nhan-tho-is017](crm-bao-hiem-nhan-tho-is017/overview.md) | 🟢 | Chưa rõ | StarUML, PlantUML, IDIC, SQL 3NF, React, Express, SQLite | `gemini`, `antigravity` |
| [paper-layered-art-asmr](paper-layered-art-asmr/overview.md) | 🟢 | 2026-11 | Video AI 9:16, ASMR, Concept & Storyboard | `chatgpt` |
| [giua-ky-ai-tools](giua-ky-ai-tools/overview.md) | ✅ | 2026-12-01 | Flutter `3.50.1`, Dart `^3.14.0`, `dart_openai ^8.0.0`, `flutter_dotenv`, Groq API, Canva MCP | `antigravity` |
| [co-tuong-online](co-tuong-online/overview.md) | 🟢 | 2026-12-09 | ASP.NET Core 8 Web API, SignalR, EF Core, SQL Server, React + Vite, WebRTC, xUnit, Jira/Confluence | `antigravity` |
| [handspeak-mobile-app](handspeak-mobile-app/overview.md) | 🟢 | 2026-12-10 | Flutter `3.50`, Provider, SQLite (`sqflite`), MediaPipe Tasks Vision (Kotlin), TTS/SOS | `antigravity` |
| [tro-ly-ai-it-got-talent](tro-ly-ai-it-got-talent/overview.md) | 🟢 | 2026-12-17 | ASP.NET Core Web API, PostgreSQL, Docker Compose, Gemini API, ChatWidget JS, CLI InitTool | `antigravity` |

> Trạng thái: 🟢 đang làm · 🟡 tạm dừng · ✅ hoàn thành · ⚫ bỏ
>
> **Dự án khác từng nhắc tên (chưa tạo hồ sơ chi tiết):** `little-things-club` (kênh hoạt hình thiếu nhi), `du-an-100-ti` (GitHub Private), `Thuc-Hanh-Lap-Trinh-Web` (GitHub Private), ~~bài tập Giữa kỳ Chủ đề 12 (`ML Kit`, `Generative AI`, `OpenCV Dart`, `STT/TTS`)~~ (đã tách thành hồ sơ chi tiết `giua-ky-ai-tools` `[2026-12-17 | antigravity | giua-ky-ai-tools]`). `[2026-11-29 | antigravity | global]`

## Quy tắc phân tách

- Thông tin của dự án nào **chỉ nằm trong thư mục dự án đó**.
- Nếu một bài học dùng được cho mọi dự án, AI đề xuất đưa lên `00-core/` qua `05-inbox/`.
- AI chỉ ghi vào dự án đang làm, không sửa dự án khác.
