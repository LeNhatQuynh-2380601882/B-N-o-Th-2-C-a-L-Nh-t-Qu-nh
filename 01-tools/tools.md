# Công cụ & môi trường

> **Tuyệt đối không ghi mật khẩu, key, token, email cá nhân.** Chỉ ghi tên dịch vụ và tên biến môi trường.

## Máy & hệ điều hành

- **Hệ điều hành:** Windows (10/11) `[2026-11-29 | antigravity | global]`
- **Máy:** Lưu trữ dự án tại ổ `D:\` `[2026-11-29 | antigravity | tam-thai-tu-sport]`
- **Terminal / shell:** PowerShell, Git `2.56.1.windows.1`, Git Credential Manager (`manager`) `[2026-11-29 | antigravity | ten-app]`
- **Ghi chú môi trường:** Chưa cài GitHub CLI (`gh`) `[2026-11-29 | antigravity | ten-app]`

## Trình soạn thảo & IDE

| Công cụ | Dùng để | Ghi chú |
|---|---|---|
| Antigravity IDE | Code & quản lý dự án với AI agent | Có tích hợp đa model AI `[2026-11-29 | antigravity | global]` |
| Visual Studio | Lập trình C# / ASP.NET Core MVC | Sinh `.vs/`, `.sln`, `.slnx` `[2026-11-29 | antigravity | tam-thai-tu-sport]` |
| Android Studio / IntelliJ | Lập trình Flutter / Dart, chạy Emulator | Sinh `.idea/`, `*.iml` `[2026-11-29 | antigravity | ten-app]` |
| VS Code | Editor dự phòng / chỉnh sửa nhanh | Luôn ignore `.vscode/` trong repo nhóm `[2026-11-29 | antigravity | ten-app]` |
| StarUML / PlantUML | Vẽ biểu đồ UML (ERD, Activity, Sequence) | Dùng cho phân tích thiết kế hệ thống `[2026-11-29 | gemini | crm-bao-hiem-nhan-tho-is017]` |

## Công cụ AI đang dùng

> Chi tiết từng AI nằm ở `03-agents/`. Ở đây chỉ liệt kê nhanh.

| AI | Dùng khi nào | File hồ sơ |
|---|---|---|
| Antigravity | Code thực chiến trong IDE, thiết lập Git/GitHub, phân tích repo | `03-agents/antigravity.md` |
| Claude | Dựng khung tài liệu/kiến trúc chuẩn mực | `03-agents/claude.md` |
| Gemini | Phân tích thiết kế hệ thống (IDIC, UML, 3NF), rà soát biểu đồ | `03-agents/gemini.md` |
| ChatGPT | Lên ý tưởng, định hướng sáng tạo nội dung video AI (concept, storyboard) | `03-agents/chatgpt.md` |
| Copilot | Hỗ trợ trong GitHub / IDE (nếu bật) | `03-agents/copilot.md` |
| Cursor | Nếu dùng Cursor IDE | `03-agents/cursor.md` |

## Dịch vụ & tài khoản (chỉ tên, không thông tin đăng nhập)

| Dịch vụ | Mục đích | Tên biến môi trường / khóa cấu hình liên quan |
|---|---|---|
| GitHub | Lưu mã nguồn (Private repo) & Não Thứ 2 | Không dùng biến môi trường (xác thực qua OAuth / Git Credential Manager) `[2026-11-29 | antigravity | global]` |
| MoMo Payment API (Sandbox) | Thanh toán thử nghiệm cho đồ án Web | `MoMoSettings:PartnerCode`, `MoMoSettings:AccessKey`, `MoMoSettings:SecretKey`, `MoMoSettings:ApiEndpoint`, `MoMoSettings:ReturnUrl`, `MoMoSettings:NotifyUrl` `[2026-11-29 | antigravity | tam-thai-tu-sport]` |
| Google Gemini API | Thử nghiệm tích hợp AI | `Gemini:ApiKey`, `Gemini:Model` `[2026-11-29 | antigravity | tam-thai-tu-sport]` |
| SQL Server (`localdb`) | Cơ sở dữ liệu local cho .NET | `ConnectionStrings:DefaultConnection`, `ASPNETCORE_ENVIRONMENT` `[2026-11-29 | antigravity | tam-thai-tu-sport]` |
| TikTok, YouTube Shorts, Instagram Reels, Facebook Reels | Nền tảng đăng tải video AI ngắn 9:16 | Không có `[2026-11-29 | chatgpt | paper-layered-art-asmr]` |

## Quản lý dự án & ghi chú

- GitHub Issues & Pull Requests (cho dự án code nhóm) `[2026-11-29 | antigravity | ten-app]`
- Não Thứ 2 (`nao-thu-2`) làm kho tri thức trung tâm cho mọi AI và mọi dự án `[2026-11-29 | antigravity | global]`
- TODO: Notion / Trello / Obsidian (nếu có dùng thêm)
