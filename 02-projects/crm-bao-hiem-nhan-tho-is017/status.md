# Trạng thái hiện tại: Hệ thống CRM Bảo hiểm Nhân thọ (IS017)

> Cập nhật lần cuối: [2026-12-13 | antigravity] (hoàn thành xây dựng web full-stack & đẩy GitHub)

## Đang làm

- Hoàn thiện tài liệu phân tích thiết kế hệ thống và các biểu đồ UML cho báo cáo tiến độ hàng tuần (Nhóm G9282 - 2 thành viên) `[2026-11-29 | gemini | crm-bao-hiem-nhan-tho-is017]`.
- Rà soát giao diện thực tế trên trình duyệt, chuẩn bị kịch bản demo và bảo vệ đồ án `[2026-12-13 | antigravity | crm-bao-hiem-nhan-tho-is017]`.

## Đã xong gần đây

- Chốt đề tài `IS017` cho nhóm 2 người (`G9282`).
- Áp dụng mô hình IDIC để định hình thực thể và phạm vi chức năng; đánh giá chuẩn hóa lược đồ CSDL đạt `3NF`.
- Tạo và rà soát các biểu đồ ERD, Activity, Sequence bằng StarUML/PlantUML `[2026-11-29 | gemini | crm-bao-hiem-nhan-tho-is017]`.
- Xây dựng trọn bộ web full-stack theo SRS IS017 (`crm-baohiem-web/`: React + Vite + Tailwind + Chart.js + Express + SQLite 11 bảng 3NF + DDL MySQL/PostgreSQL), đáp ứng UI-01→UI-10, Form thu Lead công khai và Luồng 2 ACID Transaction `[2026-12-13 | antigravity | crm-bao-hiem-nhan-tho-is017]`.
- Viết & chạy đạt `11/11` kiểm thử nghiệm thu (`AC-01` đến `AC-11`), build production frontend thành công và đẩy mã nguồn lên GitHub (`main`) `[2026-12-13 | antigravity | crm-bao-hiem-nhan-tho-is017]`.

## Việc tiếp theo

1. Chạy thử thực tế trên trình duyệt (`http://localhost:5173`) và chụp ảnh màn hình đưa vào báo cáo đồ án.
2. Chốt với giảng viên các quy ước mục 10.3 SRS (`NgayTao`, `TanSuatDongPhi`, phân quyền `Admin` vs `QuanLy`).
3. (Tùy chọn) Kiểm thử hiệu năng với bộ dữ liệu lớn 10.000 Lead theo NFR-05/NFR-06.

## Đang bị kẹt / cần Quỳnh quyết

- Không ghi nhận điểm kẹt kỹ thuật trong bản tổng kết `[2026-11-29 | gemini | crm-bao-hiem-nhan-tho-is017]`.

## Lưu ý cho AI vào làm tiếp

- Trình bày ngắn gọn bằng gạch đầu dòng, bám sát mô hình IDIC và chuẩn 3NF, tuyệt đối không suy diễn thêm thông tin ngoài dữ liệu Quỳnh cung cấp.
