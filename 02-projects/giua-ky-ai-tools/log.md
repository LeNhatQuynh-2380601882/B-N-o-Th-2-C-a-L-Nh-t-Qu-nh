# Nhật ký dự án: giua-ky-ai-tools

> Mỗi thay đổi lớn là 1 dòng, mới nhất ở **trên cùng**. Chỉ thêm, không sửa dòng cũ.
> Định dạng: `- [YYYY-MM-DD | tên-AI] loại: nội dung`
> Loại: `khởi tạo` · `tính năng` · `sửa lỗi` · `refactor` · `công nghệ-mới` · `quyết-định` · `bài-học` · `deploy`

- [2026-12-17 | antigravity] khởi tạo: tạo hồ sơ dự án `giua-ky-ai-tools` trong Não Thứ 2 và đồng bộ toàn bộ tiến độ, quyết định, bài học kỹ thuật
- [2026-12-12 | antigravity] tính năng: kết nối Canva MCP, chỉnh sửa & lưu chính thức slide 13–17 (kèm Speaker Notes) trên bản thiết kế nhóm `DAHbt-Ij5pg`; tạo kịch bản lời thoại `Thuyet_Trinh_Dart_OpenAI_LeNhatQuynh.doc`
- [2026-12-12 | antigravity] tính năng: thêm 2 model Groq miễn phí (`llama-3.3-70b-versatile`, `llama-3.1-8b-instant`) vào `OpenAiService` và hỗ trợ build + cài thành công `app-debug.apk` lên điện thoại thật Vivo V2111
- [2026-12-05 | antigravity] sửa lỗi: kéo & merge code mới (`ml_kit`, `speech_tts`) từ `origin/main`, bổ sung 7 package ML Kit vào `pubspec.yaml`, xử lý lỗi đường dẫn tiếng Việt (`D:\LapTrinhDiDong\giua-ky-ai-tools`) và lỗi cache Kotlin (`kotlin.incremental=false`)
- [2026-12-04 | antigravity] sửa lỗi: chẩn đoán lỗi Android Emulator (giảm `disk.dataPartition.size` xuống `4G` và hướng dẫn bật Windows Hypervisor Platform thay AEHD bị chặn bởi Core Isolation)
- [2026-12-02 | antigravity] tính năng: hoàn thiện module `Dart OpenAI` (Chat streaming, Tạo ảnh AI, Cài đặt API Key/`.env`, xử lý lỗi tiếng Việt chi tiết HTTP 401/429, 6/6 unit & widget test pass) trên nhánh `feature/openai` và đẩy lên GitHub (`b48641e`)
