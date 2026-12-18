# Bài học & lỗi đã gặp: giua-ky-ai-tools

> Ghi lỗi lớn và cách sửa để AI sau không lặp lại. Bài học dùng được cho mọi dự án thì đề xuất đưa lên `00-core/` qua `05-inbox/`.

---

### Lỗi `ClassNotFoundException: org.gradle.wrapper.GradleWrapperMain` khi build Android trên Windows
- **Ngày / AI:** [2026-12-05 | antigravity]
- **Triệu chứng:** Chạy `flutter run` báo `Error: Could not find or load main class org.gradle.wrapper.GradleWrapperMain` dù file `android/gradle/wrapper/gradle-wrapper.jar` hoàn toàn bình thường.
- **Nguyên nhân gốc:** Đường dẫn thư mục dự án chứa dấu tiếng Việt (`D:\LẬP TRÌNH TRÊN THIẾT BỊ DI ĐỘNG\...`) làm script `gradlew.bat` sai encoding đường dẫn classpath.
- **Cách sửa:** Đổi đường dẫn thư mục dự án sang ASCII không dấu (`D:\LapTrinhDiDong\giua-ky-ai-tools`).
- **Cách phòng tránh:** Luôn đặt thư mục chứa dự án Flutter/Android ở đường dẫn hoàn toàn không dấu, không khoảng trắng.

### Lỗi `Could not close incremental caches` của Kotlin khi compile plugin Android
- **Ngày / AI:** [2026-12-05 | antigravity]
- **Triệu chứng:** `compileDebugKotlin` thất bại đồng loạt trên `google_mlkit_*`, `flutter_tts`, `speech_to_text`, `image_picker_android` với lỗi không đóng được file `.tab` trong cache incremental.
- **Nguyên nhân gốc:** Xung đột khóa file cache tăng dần của Kotlin `2.4.20` trên Windows.
- **Cách sửa:** Thêm `kotlin.incremental=false` vào `android/gradle.properties`, chạy `.\android\gradlew.bat --stop`, `flutter clean` rồi `flutter pub get`.
- **Cách phòng tránh:** Kiểm tra cấu hình `kotlin.incremental=false` nếu gặp lỗi tương tự trên Flutter/Kotlin mới ở Windows.

### Lỗi cài AEHD (`AEHD setup failed!`) cho Android Emulator trên Windows 11
- **Ngày / AI:** [2026-12-04 | antigravity]
- **Triệu chứng:** Android Emulator không khởi động được báo thiếu hypervisor driver; cài AEHD trong Android Studio thất bại (`silent_install_safe.bat`). Ngoài ra ổ C còn dưới 12GB khiến AVD mặc định `10G` báo thiếu dung lượng tạo `userdata`.
- **Nguyên nhân gốc:** Windows 11 bật Core Isolation / Memory Integrity (`HypervisorEnforcedCodeIntegrity = 1`) chặn cài driver AEHD.
- **Cách sửa:** Giảm `disk.dataPartition.size=4G` trong `config.ini` của AVD và bật tính năng có sẵn **Windows Hypervisor Platform (WHPX)** qua `optionalfeatures` rồi khởi động lại máy.
- **Cách phòng tránh:** Trên Windows 11 có bật Memory Integrity, dùng thẳng WHPX thay vì cài AEHD.

### Chạy nhầm nút Code Runner trên VS Code với file Flutter
- **Ngày / AI:** [2026-12-12 | antigravity]
- **Triệu chứng:** Tab Output (`Code`) báo lỗi `cupertino/colors.dart ... exited with code=254`.
- **Nguyên nhân gốc:** Extension Code Runner chạy lệnh `dart` thuần thay vì `flutter run`.
- **Cách sửa:** Chạy bằng `flutter run` trong Terminal, nhấn `F5` (Flutter Debug) hoặc dùng nút Run xanh lá trong Android Studio.
- **Cách phòng tránh:** Không bấm nút Run của Code Runner đối với dự án Flutter.

### Lỗi `HTTP 429 credit_balance_exhausted` trên OpenAI API & bảo mật API key
- **Ngày / AI:** [2026-12-02 | antigravity]
- **Triệu chứng:** Gọi OpenAI API báo HTTP 429 dù key mới tạo, do gói ChatGPT web không dùng chung hạn mức với OpenAI API (chưa nạp Billing credit).
- **Nguyên nhân gốc:** Tài khoản OpenAI API có số dư 0 credit.
- **Cách sửa:** Hiển thị chi tiết nguyên nhân từ phản hồi API trong `OpenAiService.formatError`, đồng thời tích hợp thêm provider tương thích OpenAI miễn phí (**Groq**) để demo Chat AI thật; nhắc Quỳnh thu hồi ngay API key lỡ dán vào khung chat.
- **Cách phòng tránh:** Không bao giờ dán khóa API vào chat/slide; luôn ưu tiên kiểm tra hạn mức hoặc dùng provider miễn phí tương thích khi demo học tập.
