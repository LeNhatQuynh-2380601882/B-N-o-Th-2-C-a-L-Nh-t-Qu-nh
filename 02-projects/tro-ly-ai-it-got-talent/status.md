# Trạng thái hiện tại: Trợ lý AI Phân quyền theo Phòng ban (`tro-ly-ai-it-got-talent`)

> Cập nhật lần cuối: [2026-12-18 | antigravity]

## Đang làm

- Hoàn thiện tích hợp dữ liệu mẫu 3 phòng ban (`kinh-doanh`, `ky-thuat`, `nhan-su`) và kiểm thử bộ 40 câu test (`sample-data/test-cases/bo-40-cau-test.csv`) chuẩn bị cho HUTECH IT Got Talent 2026. `[2026-12-18 | antigravity | tro-ly-ai-it-got-talent]`

## Đã xong gần đây

- Khởi tạo repo GitHub `Tr-l-o-IT-GOT-TALENT` và đẩy khung kiến trúc 3 lớp hoàn chỉnh (`EnterpriseAi.sln`: `CoreApi`, `InitTool`, `ChatWidget`, `AdminUi`, `profiles/`, `installer/`, `docker-compose.yml`). `[2026-12-18 | antigravity | tro-ly-ai-it-got-talent]`
- Hoàn thiện script tạo user DB chỉ đọc cho cả 3 hệ quản trị: SQL Server, MySQL, PostgreSQL (`installer/db-readonly/`). `[2026-12-18 | antigravity | tro-ly-ai-it-got-talent]`

## Việc tiếp theo

1. Chạy kiểm thử toàn bộ 40 câu test chống lộ dữ liệu chéo phòng ban (BR02/BR06).
2. Hoàn thiện slide & kịch bản demo Bán kết/Chung kết trong `docs/`.

## Lưu ý cho AI vào làm tiếp

- Không bao giờ bỏ qua bước lọc phân quyền ở backend (`BR02`) trước khi gửi context cho LLM. `[2026-12-18 | antigravity | tro-ly-ai-it-got-talent]`
- Repo có tên GitHub `Tr-l-o-IT-GOT-TALENT` (do tạo từ tiêu đề tiếng Việt); các repo sau cần tuân thủ quy tắc đặt tên ASCII không dấu trong `00-core/working-rules.md`. `[2026-12-18 | antigravity | tro-ly-ai-it-got-talent]`
