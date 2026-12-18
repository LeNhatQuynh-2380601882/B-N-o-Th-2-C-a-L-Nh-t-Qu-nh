# Tổng quan dự án: Trợ lý AI Phân quyền theo Phòng ban (`tro-ly-ai-it-got-talent`)

## Thông tin chung

- **Tên dự án:** Trợ lý AI Phân quyền theo Phòng ban (`tro-ly-ai-it-got-talent`) — Dự thi **HUTECH IT Got Talent 2026** `[2026-12-18 | antigravity | tro-ly-ai-it-got-talent]`
- **Mô tả 1 câu:** Trợ lý AI doanh nghiệp kiến trúc 3 lớp (ASP.NET Core Web API + PostgreSQL + Chat Widget JS + Admin UI + CLI `InitTool`) hỗ trợ trả lời khách hàng và nhân viên theo phân quyền phòng ban, đọc dữ liệu sống chỉ đọc (read-only), chuyển nhân viên thật kèm tóm tắt và đóng gói bộ cài nhúng nhanh vào web có sẵn. `[2026-12-18 | antigravity | tro-ly-ai-it-got-talent]`
- **Mục tiêu:** Xây dựng sản phẩm hoàn chỉnh phục vụ dự thi HUTECH IT Got Talent 2026, đảm bảo 7 quy tắc nghiệp vụ cốt lõi (`BR01`–`BR07`) chống rò rỉ dữ liệu nội bộ giữa các phòng ban. `[2026-12-18 | antigravity | tro-ly-ai-it-got-talent]`
- **Thành viên & vai trò:**
  - **Lê Nhật Quỳnh:** Kỹ thuật, kiến trúc 3 lớp, Backend Core API, CLI `InitTool` & đóng gói bộ cài Windows (`installer/`).
  - **Huy:** Nghiệp vụ, dữ liệu mẫu 3 phòng ban (`kinh-doanh`, `ky-thuat`, `nhan-su`), bộ 40 câu test, slide & demo. `[2026-12-18 | antigravity | tro-ly-ai-it-got-talent]`
- **Người dùng đích:** Doanh nghiệp cần nhúng trợ lý AI có kiểm soát phân quyền theo phòng ban vào hệ thống web sẵn có (ASP.NET MVC, PHP...). `[2026-12-18 | antigravity | tro-ly-ai-it-got-talent]`
- **Ngày bắt đầu:** 2026-12-17 `[2026-12-18 | antigravity | tro-ly-ai-it-got-talent]`
- **Trạng thái:** 🟢 đang làm `[2026-12-18 | antigravity | tro-ly-ai-it-got-talent]`
- **Link repo:** `https://github.com/LeNhatQuynh-2380601882/Tr-l-o-IT-GOT-TALENT` `[2026-12-18 | antigravity | tro-ly-ai-it-got-talent]`
- **Link demo / production:** Local Docker (`http://localhost:5080/api/health`, trang quản trị `/ai-admin`) `[2026-12-18 | antigravity | tro-ly-ai-it-got-talent]`

## Phạm vi & Quy tắc nghiệp vụ cốt lõi (BR01–BR07)

- **BR01:** Câu hỏi đầu tiên chỉ dùng phân loại phòng ban/chủ đề, không cấp quyền. `[2026-12-18 | antigravity | tro-ly-ai-it-got-talent]`
- **BR02:** Nội dung nội bộ chỉ trả về cho nhân viên đúng phòng ban — **lọc tại backend trước khi gửi cho AI**. `[2026-12-18 | antigravity | tro-ly-ai-it-got-talent]`
- **BR03:** Quản lý/duyệt tài liệu phòng ban nào yêu cầu tài khoản đúng phòng ban đó. `[2026-12-18 | antigravity | tro-ly-ai-it-got-talent]`
- **BR04:** Database web chủ chỉ được **đọc** (user read-only + whitelist bảng/cột: SQL Server, MySQL, PostgreSQL). `[2026-12-18 | antigravity | tro-ly-ai-it-got-talent]`
- **BR05:** Mọi câu trả lời phải kèm nguồn; thiếu nguồn phải báo chưa có thông tin và ghi nhận vào danh sách câu cần bổ sung. `[2026-12-18 | antigravity | tro-ly-ai-it-got-talent]`
- **BR06:** AI chỉ sử dụng tài liệu ở trạng thái **đã duyệt**. `[2026-12-18 | antigravity | tro-ly-ai-it-got-talent]`
- **BR07:** Ca chuyển nhân viên thật (`HandoffController`) chỉ nhân viên đúng phòng ban xem/nhận, lưu trong DB lõi. `[2026-12-18 | antigravity | tro-ly-ai-it-got-talent]`

## Công nghệ dùng trong dự án

| Công nghệ | Vai trò | Lý do chọn |
|---|---|---|
| ASP.NET Core Web API (`CoreApi`) | Lõi AI, phân quyền, FTS, Gemini API, Handoff | Kiến trúc tách lớp rõ ràng, phù hợp stack .NET thế mạnh `[2026-12-18 | antigravity | tro-ly-ai-it-got-talent]` |
| PostgreSQL + Docker Compose | Lưu trữ dữ liệu lõi & đóng gói môi trường chạy nhanh | Triển khai đồng nhất chỉ với `docker compose up --build` `[2026-12-18 | antigravity | tro-ly-ai-it-got-talent]` |
| Vanilla JS (`ChatWidget`) & HTML (`AdminUi`) | Khung chat nhúng 1 dòng script & trang `/ai-admin` (wizard 6 bước + test lộ dữ liệu) | Nhẹ, nhúng nhanh vào mọi hệ thống web có sẵn `[2026-12-18 | antigravity | tro-ly-ai-it-got-talent]` |
| .NET CLI (`InitTool`) + YAML Profiles + Batch (`installer/`) | Tự nhận diện stack dự án (ASP.NET MVC, PHP), sinh lớp nối token & cài đặt nhanh Windows | Tự động hóa triển khai, giảm thao tác thủ công cho doanh nghiệp `[2026-12-18 | antigravity | tro-ly-ai-it-got-talent]` |
| SQL Read-only Scripts (`SQL Server`, `MySQL`, `PostgreSQL`) | Tạo tài khoản DB chỉ đọc tuân thủ BR04 | Đảm bảo an toàn dữ liệu sống của hệ thống chủ `[2026-12-18 | antigravity | tro-ly-ai-it-got-talent]` |

## Biến môi trường (chỉ tên, không giá trị)

| Tên biến | Dùng cho |
|---|---|
| `GEMINI_API_KEY` | Khóa gọi Google Gemini API trong `.env` (không commit) `[2026-12-18 | antigravity | tro-ly-ai-it-got-talent]` |

## AI tham gia dự án

| AI | Vai trò trong dự án |
|---|---|
| `antigravity` | Đồng bộ hồ sơ dự án từ repo GitHub `Tr-l-o-IT-GOT-TALENT` vào Não Thứ 2 và tích hợp thành tích vào CV ứng tuyển `[2026-12-18 | antigravity | tro-ly-ai-it-got-talent]` |
