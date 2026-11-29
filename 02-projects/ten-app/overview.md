# Tổng quan dự án: Đồ án Lập trình trên thiết bị di động (`ten-app`)

## Thông tin chung

- **Tên dự án:** `ten-app` (Đồ án cuối kỳ môn Lập trình trên thiết bị di động)
- **Mô tả 1 câu:** Khung dự án ứng dụng di động Flutter cho đồ án cuối kỳ môn Lập trình trên thiết bị di động (nhóm 5 thành viên), đang ở giai đoạn khởi tạo template mặc định và chuẩn hóa quy trình Git/GitHub.
- **Mục tiêu:** Xây dựng sản phẩm đồ án cuối kỳ cho nhóm 5 thành viên (Lê Nhật Quỳnh làm nhóm trưởng/chủ repo), áp dụng quy trình Git nhóm chặt chẽ.
- **Người dùng đích:** Chưa xác định (nhóm chưa chốt ý tưởng app cuối kỳ).
- **Ngày bắt đầu:** 2026-11-25 (commit `40d5bf1`)
- **Trạng thái:** 🟢 đang làm
- **Link repo:** https://github.com/LeNhatQuynh-2380601882/-N-L-P-TR-NH-DI-NG.git
- **Link demo / production:** Chưa có

## Phạm vi

- **Có làm:** Đồ án cuối kỳ trên 1 Flutter project chung (`pubspec.yaml` ở root), tách module theo chức năng trong `lib/` cho 5 thành viên, áp dụng `CONTRIBUTING.md`, bảng đóng góp `README.md` và `.gitignore` chuẩn mobile.
- **Không làm (để tránh lan man):** Không gộp code demo bài Giữa kỳ (*Chủ đề 12: AI/Tools* với Google ML Kit, Google Generative AI, Dart OpenAI, STT/TTS, OpenCV Dart) vào repo này `[2026-11-29 | antigravity | ten-app]`.

## Công nghệ dùng trong dự án

| Công nghệ | Vai trò | Lý do chọn |
|---|---|---|
| Flutter & Dart (`^3.14.0`) | Framework & ngôn ngữ mobile đa nền tảng | Yêu cầu môn học, 1 codebase cho Android/iOS `[2026-11-29 | antigravity | ten-app]` |
| `material_ui` (`^1.1.0`), `cupertino_icons` (`^1.0.8`) | UI & icon | Có sẵn trong cấu hình Flutter khởi tạo `[2026-11-29 | antigravity | ten-app]` |
| `flutter_lints` (`^6.0.0`), `flutter_test` | Lint & widget test | Chuẩn hóa chất lượng code nhóm `[2026-11-29 | antigravity | ten-app]` |
| Git / GitHub | Quản lý mã nguồn, Issue, PR | Làm việc nhóm 5 người tránh xung đột `[2026-11-29 | antigravity | ten-app]` |

## Biến môi trường (chỉ tên, không giá trị)

| Tên biến | Dùng cho |
|---|---|
| *(chưa có `.env`; `.gitignore` đã cấu hình chặn `.env`, `.env.*` và giữ `!.env.example`)* | |

## Quy tắc riêng của dự án

- Quy trình `CONTRIBUTING.md`: `user.name` theo định dạng `MSSV_HoVaTen`; tạo Issue trước khi code (1 người/Issue); nhánh `feature/<MSSV>-issue-<Số_Issue>-<Tên_ngắn_gọn>` (hoặc `fix/...`); khóa nhánh `main`; Conventional Commits (`feat:`, `fix:`, `refactor:`, `docs:`); PR bắt buộc có mô tả, ảnh/GIF chạy trên Emulator/thiết bị thật và tối thiểu 1 Approve; cập nhật bảng đóng góp trong `README.md` `[2026-11-29 | antigravity | ten-app]`.
- Bảo vệ file build/secret mobile trong `.gitignore`: `.vscode/`, `*.apk`, `*.aab`, `*.ipa`, `*.jar`, `*.zip`, `android/.gradle/`, `android/local.properties`, `android/key.properties`, `key.properties`, `*.jks`, `*.keystore`, `ios/Pods/`, `ios/.symlinks/`, `**/Flutter/ephemeral/`.

## AI tham gia dự án

| AI | Vai trò trong dự án |
|---|---|
| `antigravity` | Chuyển thể `CONTRIBUTING.md`, cập nhật `.gitignore` & `README.md`, khởi tạo Git/push 2 commit đầu (`40d5bf1`, `66ef4df`), lập bảng phân công nhóm 5 người cho Giữa kỳ & Cuối kỳ `[2026-11-29 | antigravity | ten-app]` |
