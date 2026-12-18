# Hồ sơ AI: Antigravity

- **Tên dùng trong nhãn:** `antigravity`
- **Nhà cung cấp / nền tảng:** Google (Antigravity IDE có tích hợp agent & terminal)
- **Mô hình đang chạy bên trong:** Gemini 4 / Gemini 4 Hydrogen (High) (có thể đổi theo cấu hình IDE) `[2026-11-29 | antigravity | global]`
- **Cách Quỳnh dùng:** IDE tích hợp trực tiếp với thư mục workspace, chạy lệnh Git/PowerShell và phân tích mã nguồn `[2026-11-29 | antigravity | global]`
- **File chỉ dẫn riêng:** `GEMINI.md` / `AGENTS.md`

## Điểm mạnh (theo trải nghiệm thực tế)

- Đọc hiểu toàn bộ codebase (ASP.NET Core MVC, Flutter/Dart), rà soát dependency, kiến trúc, lỗ hổng cấu hình rất nhanh và chính xác `[2026-11-29 | antigravity | tam-thai-tu-sport]`.
- Thao tác thực chiến Git/GitHub tốt: lập `.gitignore`, viết `CONTRIBUTING.md` / `README.md`, tách repo độc lập, giải quyết conflict và dọn token URL `[2026-11-29 | antigravity | global]`.
- Hỗ trợ chỉ dẫn từng bước trực quan khi Quỳnh gửi ảnh chụp màn hình `[2026-11-29 | antigravity | ten-app]`.

## Điểm yếu / hay sai

- Dễ bị suy diễn gộp nhầm bối cảnh nếu nhìn thấy ảnh từ thành viên nhóm có ngữ cảnh khác (ví dụ suýt nhầm repo cuối kỳ `ten-app` thành bài giữa kỳ ML Kit trước khi Quỳnh đính chính) `[2026-11-29 | antigravity | ten-app]`.
- Khi viết script Python trên Windows dễ quên ép `utf-8` dẫn tới lỗi `UnicodeEncodeError (cp1252)` `[2026-11-29 | antigravity | tam-thai-tu-sport]`.
- Trong sandbox mặc định bị chặn truy cập mạng (cần Quỳnh phê duyệt chạy ngoài sandbox khi `git push` hoặc tự tạo repo qua trình duyệt) `[2026-11-29 | antigravity | ten-app]`.

## Nên giao việc gì

- Khảo sát, refactor, viết code trong dự án thật; cấu hình Git/GitHub, `.gitignore`, tài liệu kỹ thuật & kiểm tra bảo mật repo.
- Tổng hợp và đồng bộ tri thức vào Não Thứ 2 (`nao-thu-2`).

## Không nên giao việc gì

- Tự ý gộp hoặc push hàng loạt thư mục trên ổ đĩa khi chưa xác nhận rõ từng thư mục với Quỳnh.

## Đóng góp theo dự án

| Ngày | Dự án | Đã làm gì |
|---|---|---|
| 2026-11-25 | `ten-app` | Chuẩn hóa `CONTRIBUTING.md`, `.gitignore`, bảng 5 thành viên `README.md`, khởi tạo Git & push 2 commit đầu, lập bảng phân công Giữa kỳ & Cuối kỳ |
| 2026-11-29 | `tam-thai-tu-sport` | Quét ổ D, tách & push 2 repo Private (`du-an-100-ti`, `Thuc-Hanh-Lap-Trinh-Web`), dọn token remote URL, trích xuất đầy đủ hồ sơ kiến trúc & bài học |
| 2026-11-29 | `nao-thu-2` | Hoàn thiện Não Thứ 2 (4 dự án, `00-core/`, `01-tools/`, `03-agents/`, scripts) và thêm chế độ tự động onboard khi được gọi từ dự án khác (`AGENTS.md` Mục 0, `.cursor/rules`, `export-context.ps1`) |
| 2026-12-13 | `crm-bao-hiem-nhan-tho-is017` | Xây dựng full-stack web CRM & BI (React + Express + SQLite 11 bảng 3NF, UI-01→UI-10, Luồng 2 ACID, pass 11/11 AC test), đẩy lên GitHub và đồng bộ Não Thứ 2 |
| 2026-12-17 | `giua-ky-ai-tools` | Hoàn thiện module cá nhân `Dart OpenAI` (`dart_openai ^8.0.0`, Chat streaming, Tạo ảnh, Cài đặt API/Groq, 6/6 test pass), xử lý lỗi build Android/Gradle/Emulator & cài lên Vivo V2111, soạn lời thoại Word và chỉnh sửa trực tiếp slide 13–17 trên Canva qua Canva MCP, đồng bộ hồ sơ dự án lên Não Thứ 2 |
| 2026-12-17 | `co-tuong-online` | Rà soát Jira/Confluence Sprint 0, hoàn thiện SRS 1.0 & đặc tả `UC-07` (`CT-84`), review kiến trúc `CT-18`, thiết lập Git repo/`develop`/`CONTRIBUTING.md`/PR template/Branch protection & đóng `CT-14`, đồng bộ dự án vào Não Thứ 2 |
| 2026-12-17 | `handspeak-mobile-app` | Xây dựng pipeline 21 điểm khung xương MediaPipe (Kotlin Native + `hand_landmarker.task`) & chấm điểm khuôn cố định từ KVSL, mở rộng 25 ký hiệu/15 câu quiz, hoàn thiện 6 màn hình, Provider, Dark Mode, Việt/Anh, Responsive tablet (18/18 test pass) và đồng bộ Não Thứ 2 |
| 2026-12-17 | `tam-thai-tu-sport` | Đối soát lại codebase, cây thư mục và trạng thái Git/remote thực tế (local `main` đi trước `origin/main` 2 commit, working tree còn 4 file comment phản biện), ghi nhận workaround `http.sslBackend=openssl` và cập nhật đồng bộ Não Thứ 2 |
| 2026-12-18 | `tro-ly-ai-it-got-talent` | Trích xuất và đồng bộ hồ sơ dự án Trợ lý AI Phân quyền theo Phòng ban (HUTECH IT Got Talent 2026) từ GitHub vào Não Thứ 2, cập nhật `05-inbox/` và tùy biến `CVNEW/1.docx` theo JD Quản trị Hệ thống Phần mềm / MISA |

## Thay đổi phiên bản / khả năng

| Ngày | Thay đổi |
|---|---|
| 2026-11-29 | Chạy trên mô hình Gemini 4 Hydrogen (High) |
| 2026-12-12 | Tích hợp plugin Canva MCP chỉnh sửa trực tiếp bản thiết kế Canva; chạy trên Gemini 4 Neon (Medium) |
| 2026-12-17 | Chạy trên mô hình Gemini 4 Neon (Medium) `[2026-12-17 | antigravity | co-tuong-online]` |
