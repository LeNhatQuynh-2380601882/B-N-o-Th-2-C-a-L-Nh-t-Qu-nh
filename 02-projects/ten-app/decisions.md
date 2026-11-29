# Nhật ký quyết định: Đồ án Lập trình trên thiết bị di động (`ten-app`)

### #001: Tách bạch repo Giữa kỳ và repo Cuối kỳ
- **Ngày / AI:** [2026-11-25 | antigravity]
- **Bối cảnh:** Nhóm có cả bài Giữa kỳ (Chủ đề 12: AI/Tools) và Đồ án Cuối kỳ, một thành viên suýt đưa code ML Kit giữa kỳ vào repo cuối kỳ.
- **Quyết định:** Tách riêng repo Giữa kỳ và repo Cuối kỳ `ten-app`; giữ 1 `pubspec.yaml` duy nhất ở gốc và chia module trong `lib/` cho 5 thành viên.
- **Trạng thái:** Hiệu lực

### #002: Áp dụng quy trình Git nhóm & `.gitignore` chuẩn mobile
- **Ngày / AI:** [2026-11-25 | antigravity]
- **Bối cảnh:** Nhóm 5 người làm chung dễ xung đột hoặc đẩy nhầm file build `.apk`, `.gradle`, `local.properties`, keystore.
- **Quyết định:** Áp dụng `CONTRIBUTING.md` (Issue -> Branch -> Conventional Commits -> PR + ảnh chạy thật + 1 Approve) và chặn `.vscode/`, artifact build, keystore trong `.gitignore`.
- **Trạng thái:** Hiệu lực
