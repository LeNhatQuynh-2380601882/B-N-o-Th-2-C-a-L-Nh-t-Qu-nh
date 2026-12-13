# Tổng quan dự án: Hệ thống CRM Bảo hiểm Nhân thọ (IS017)

## Thông tin chung

- **Tên dự án:** Hệ thống CRM và phân tích hành vi khách hàng cho doanh nghiệp bảo hiểm nhân thọ (Mã đề tài: IS017 - Nhóm G9282)
- **Mô tả 1 câu:** Xây dựng tài liệu phân tích thiết kế hệ thống CRM bảo hiểm nhân thọ theo quy trình IDIC cho đồ án sinh viên nhóm 2 người.
- **Mục tiêu:** Hoàn thành tài liệu phân tích thiết kế hệ thống (ERD, Activity, Sequence, chuẩn hóa 3NF) phục vụ báo cáo tiến độ hàng tuần và đồ án môn học.
- **Người dùng đích:** Doanh nghiệp bảo hiểm nhân thọ (quản lý & phân tích hành vi khách hàng).
- **Ngày bắt đầu:** Không rõ (nhập vào Não Thứ 2 ngày 2026-11-29)
- **Trạng thái:** 🟢 đang làm
- **Link repo:** ~~Không có (tài liệu phân tích thiết kế hệ thống)~~ `https://github.com/LeNhatQuynh-2380601882/H-th-ng-CRM-Ph-n-t-ch-h-nh-vi-kh-ch-h-ng-B-o-hi-m-nh-n-th-.git` (đã đẩy full-stack web `crm-baohiem-web/` + khung Laravel tham chiếu `crm-baohiem/`) `[2026-12-13 | antigravity | crm-bao-hiem-nhan-tho-is017]`
- **Link demo / production:** Local dev (`http://localhost:5173` Frontend, `http://localhost:4000` Backend API) `[2026-12-13 | antigravity | crm-bao-hiem-nhan-tho-is017]`

## Phạm vi

- **Có làm:** Xác định phạm vi chức năng, cấu trúc thực thể theo quy trình nghiệp vụ IDIC (`Identify - Differentiate - Interact - Customize`), chuẩn hóa lược đồ CSDL đạt `3NF`, vẽ và rà soát biểu đồ UML (ERD, Activity Diagram, Sequence Diagram).
- **Không làm (để tránh lan man):** Không tự suy diễn thông tin ngoài phạm vi tài liệu đã trao đổi.

## Công nghệ dùng trong dự án

| Công nghệ | Vai trò | Lý do chọn |
|---|---|---|
| StarUML | Vẽ biểu đồ UML | Công cụ mô hình hóa chuẩn cho đồ án `[2026-11-29 | gemini | crm-bao-hiem-nhan-tho-is017]` |
| PlantUML | Vẽ/biểu diễn UML bằng text | Dễ tạo, chỉnh sửa và rà soát cùng AI `[2026-11-29 | gemini | crm-bao-hiem-nhan-tho-is017]` |
| Mô hình hóa UML & CSDL quan hệ (3NF) | Thiết kế hệ thống & dữ liệu | Đảm bảo chuẩn hóa dữ liệu và luồng nghiệp vụ `[2026-11-29 | gemini | crm-bao-hiem-nhan-tho-is017]` |
| React 19 (Vite) + Tailwind CSS + Chart.js | Giao diện 10 màn hình UI (Kanban kéo thả, Hồ sơ 360°, Dashboard BI) | Khớp đề xuất chính mục 8 SRS, chạy ngay bằng Node.js `[2026-12-13 | antigravity | crm-bao-hiem-nhan-tho-is017]` |
| Node.js (Express) + JWT + `bcryptjs` + `helmet` | Backend REST API, phân quyền RBAC & phạm vi dữ liệu, Luồng 2 ACID | Tách lớp rõ ràng (`routes`/`services`/`db`), chạy mượt trên Windows `[2026-12-13 | antigravity | crm-bao-hiem-nhan-tho-is017]` |
| SQLite (`node:sqlite`) + DDL MySQL/PostgreSQL | Lưu trữ 11 bảng 3NF, khóa ngoại, giao dịch `BEGIN IMMEDIATE` | Không cần bật XAMPP khi dev; kèm file `schema_mysql_postgresql.sql` để nộp báo cáo `[2026-12-13 | antigravity | crm-bao-hiem-nhan-tho-is017]` |

## Biến môi trường (chỉ tên, không giá trị)

| Tên biến | Dùng cho |
|---|---|
| `PORT` | Cổng chạy Backend Express (mặc định `4000`) `[2026-12-13 | antigravity | crm-bao-hiem-nhan-tho-is017]` |
| `DB_PATH` | Đường dẫn file SQLite `[2026-12-13 | antigravity | crm-bao-hiem-nhan-tho-is017]` |
| `JWT_SECRET`, `JWT_EXPIRES_IN` | Ký & thời hạn phiên JWT `[2026-12-13 | antigravity | crm-bao-hiem-nhan-tho-is017]` |
| `ALERT_RED_DAYS`, `ALERT_YELLOW_DAYS` | Ngưỡng cảnh báo màu hạn đóng phí hợp đồng (mặc định `7` / `30` ngày) `[2026-12-13 | antigravity | crm-bao-hiem-nhan-tho-is017]` |

## Quy tắc riêng của dự án

- Bám sát quy trình nghiệp vụ **IDIC** (Identify - Differentiate - Interact - Customize).
- Lược đồ CSDL phải đạt dạng chuẩn **3NF**.
- Giao tiếp với AI ngắn gọn, trình bày dạng gạch đầu dòng trực diện `[2026-11-29 | gemini | crm-bao-hiem-nhan-tho-is017]`.

## AI tham gia dự án

| AI | Vai trò trong dự án |
|---|---|
| `gemini` | Xác định phạm vi chức năng/thực thể theo IDIC, đánh giá phương án chuẩn hóa 3NF, tạo & rà soát biểu đồ UML (ERD, Activity, Sequence) `[2026-11-29 | gemini | crm-bao-hiem-nhan-tho-is017]` |
| `antigravity` | Xây dựng hoàn chỉnh ứng dụng web full-stack (`crm-baohiem-web/`: React + Express + SQLite 11 bảng 3NF, 10 màn hình UI, Luồng 2 ACID, 11 test nghiệm thu AC-01→AC-11) và đẩy lên GitHub `[2026-12-13 | antigravity | crm-bao-hiem-nhan-tho-is017]` |
