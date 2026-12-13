# Nhật ký quyết định: Hệ thống CRM Bảo hiểm Nhân thọ (IS017)

### #001: Áp dụng mô hình IDIC và chuẩn hóa 3NF
- **Ngày / AI:** [2026-11-29 | gemini]
- **Bối cảnh:** Đồ án phân tích thiết kế hệ thống CRM cho doanh nghiệp bảo hiểm nhân thọ (Mã đề tài IS017 - Nhóm G9282, 2 thành viên).
- **Quyết định:** Dùng quy trình nghiệp vụ **IDIC** (Identify - Differentiate - Interact - Customize) để xác định thực thể và chức năng; chuẩn hóa lược đồ CSDL quan hệ đạt chuẩn **3NF**; mô hình hóa bằng StarUML/PlantUML (ERD, Activity, Sequence).
- **Trạng thái:** Hiệu lực

### #002: Chọn stack React + Node.js (Express) + SQLite tích hợp sẵn
- **Ngày / AI:** [2026-12-13 | antigravity]
- **Bối cảnh:** Trong workspace có sẵn khung overlay Laravel (`crm-baohiem/`), nhưng máy chưa cài Composer và mục 8 SRS đề xuất chính là React + Node.js (Express).
- **Quyết định:** Quỳnh chọn xây dựng web mới (`crm-baohiem-web/`) bằng **React (Vite + Tailwind + Chart.js)** + **Node.js (Express)** + **SQLite (`node:sqlite`)** để chạy ngay không cần bật XAMPP, đồng thời xuất kèm `schema_mysql_postgresql.sql` chuẩn 11 bảng 3NF để nộp báo cáo. Chốt quy ước mục 10.3: thêm `NgayTao`, `TanSuatDongPhi`, `UNIQUE(MaCoHoi)`, hợp đồng mới mặc định `HieuLuc`.
- **Trạng thái:** Hiệu lực
