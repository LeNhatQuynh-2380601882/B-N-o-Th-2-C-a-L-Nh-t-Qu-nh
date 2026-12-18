# Quyết định kiến trúc: Trợ lý AI Phân quyền theo Phòng ban

- [2026-12-18 | antigravity | tro-ly-ai-it-got-talent] **Kiến trúc 3 lớp (`CoreApi` + `ChatWidget`/`AdminUi` + `InitTool`):** Tách lõi AI chạy Docker độc lập để nhúng nhanh vào các hệ thống web sẵn có (ASP.NET MVC, PHP) qua 1 dòng script và profile YAML.
- [2026-12-18 | antigravity | tro-ly-ai-it-got-talent] **Chống rò rỉ dữ liệu ở tầng Backend (BR02 & BR04):** Lọc tài liệu theo phòng ban ở backend trước khi đưa vào prompt LLM và chỉ cấp quyền read-only + whitelist bảng/cột cho DB hệ thống chủ.
