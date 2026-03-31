# Week4_2 Flutter App

## 1. Giới thiệu

`week4_2` là một project Flutter tái hiện 4 giao diện mobile từ file Figma:

- Onboarding
- Home
- Appointment Detail Voice Call
- My Appointment Voice Call Run

Ứng dụng được code lại theo hướng bám sát giao diện Figma, sử dụng asset thật đã tải về local từ thiết kế thay vì dùng ảnh placeholder. Project hiện tập trung vào:

- Dựng UI sát thiết kế
- Tạo luồng điều hướng giữa 4 màn hình
- Thêm một số tương tác cơ bản để màn hình hoạt động như một demo app hoàn chỉnh

Figma tham chiếu:

- File: `Project_TTNM`
- Node gốc: `Week4_2`
- Link: <https://www.figma.com/design/CRxkSo8OVH5ahdVjpdtx5Q/Project_TTNM?node-id=1-271&m=dev>

## 2. Tính năng hiện có

### 2.1. Onboarding

- Hiển thị ảnh bác sĩ, nền xanh, phần headline và nút `Get Started`
- Nhấn `Get Started` để chuyển sang màn `Home`

### 2.2. Home

- Header chào người dùng
- Ô tìm kiếm bác sĩ
- Danh mục lọc nhanh: `All`, `Fever`, `Cough`, `Nauseated`
- Danh sách `Favourite Doctor`
- Card `Top Doctor`
- Bottom navigation dạng mockup giống Figma

Tương tác hiện có:

- Gõ vào ô search để lọc tên/chuyên khoa bác sĩ
- Chọn category để thay đổi trạng thái hiển thị
- Nhấn card `Top Doctor` hoặc icon `Calendar` để vào màn chi tiết lịch hẹn
- Nhấn icon `Message` để vào màn voice call

### 2.3. Appointment Detail Voice Call

- Màn hình chi tiết bác sĩ
- Thông tin rating, review, số bệnh nhân, số năm kinh nghiệm
- Phần `About Me`
- Nút `Voice Call (14.30 - 15.00 PM)`

Tương tác hiện có:

- Nhấn nút back để quay lại
- Nhấn nút voice call để mở màn gọi điện

### 2.4. My Appointment Voice Call Run

- Nền blur từ ảnh bác sĩ
- Avatar bác sĩ ở giữa
- Thanh trạng thái cuộc gọi
- Bộ nút điều khiển gồm loa, kết thúc cuộc gọi, microphone

Tương tác hiện có:

- Bộ đếm thời gian cuộc gọi giảm theo giây
- Nút loa và microphone có thể bật/tắt trạng thái
- Nút đỏ kết thúc cuộc gọi để quay lại màn trước

## 3. Công nghệ sử dụng

- Flutter
- Dart
- [`flutter_svg`](https://pub.dev/packages/flutter_svg): render icon và status bar SVG
- [`google_fonts`](https://pub.dev/packages/google_fonts): dùng font Inter gần với thiết kế Figma

## 4. Cấu trúc project

```text
week4_2/
├─ assets/
│  ├─ icons/
│  ├─ images/
│  └─ status/
│     ├─ dark/
│     └─ light/
├─ lib/
│  ├─ appointment_detail_screen.dart
│  ├─ home_screen.dart
│  ├─ main.dart
│  ├─ onboarding_screen.dart
│  ├─ phone_mockup.dart
│  ├─ voice_call_screen.dart
│  └─ theme/
│     └─ app_theme.dart
├─ test/
│  └─ widget_test.dart
└─ pubspec.yaml
```

### Giải thích nhanh

- `lib/main.dart`: entrypoint của ứng dụng
- `lib/onboarding_screen.dart`: màn hình onboarding
- `lib/home_screen.dart`: màn hình home với search và lọc category
- `lib/appointment_detail_screen.dart`: màn hình chi tiết lịch hẹn
- `lib/voice_call_screen.dart`: màn hình cuộc gọi
- `lib/phone_mockup.dart`: widget dùng chung như mockup điện thoại, status bar, home indicator, primary button
- `lib/theme/app_theme.dart`: màu sắc, typography và theme dùng chung
- `assets/`: toàn bộ ảnh và icon lấy từ Figma

## 5. Thiết kế và nguyên tắc triển khai

Project được dựng theo các nguyên tắc sau:

- Bám sát bố cục Figma thay vì tự ý thêm chi tiết mới
- Ưu tiên dùng đúng màu, font, spacing và asset từ Figma
- Không dùng placeholder network image trong code chính
- Tách các phần dùng chung để dễ bảo trì
- Chỉ thêm tương tác tối thiểu để app chạy được như một demo thực tế

Lưu ý:

- App hiện là bản UI demo theo thiết kế
- Chưa có backend, API, đăng nhập, dữ liệu động hoặc realtime call thật
- Các dữ liệu như tên bác sĩ, rating, lịch hẹn hiện đang là dữ liệu tĩnh theo Figma

## 6. Hướng dẫn cài đặt

### 6.1. Yêu cầu môi trường

- Flutter SDK
- Dart SDK
- Android Studio hoặc VS Code
- Emulator Android/iOS hoặc thiết bị thật

Kiểm tra môi trường:

```bash
flutter doctor
```

### 6.2. Cài dependency

Trong thư mục project, chạy:

```bash
flutter pub get
```

## 7. Cách chạy project

### Chạy app

```bash
flutter run
```

Nếu muốn chọn thiết bị cụ thể:

```bash
flutter devices
flutter run -d <device_id>
```

### Phân tích source

```bash
flutter analyze
```

### Chạy test

```bash
flutter test
```

## 8. Hướng dẫn sử dụng ứng dụng

### Bước 1. Mở app

Khi chạy app, màn đầu tiên là `Onboarding`.

Bạn sẽ thấy:

- Ảnh bác sĩ
- Phần giới thiệu ngắn
- Nút `Get Started`

### Bước 2. Vào Home

Nhấn `Get Started` để đi tới màn `Home`.

Tại đây bạn có thể:

- Xem thông tin người dùng ở phần đầu màn hình
- Gõ từ khóa vào ô `Search Doctor...`
- Chọn category lọc nhanh
- Xem danh sách bác sĩ yêu thích
- Xem card `Top Doctor`

### Bước 3. Xem chi tiết lịch hẹn

Từ `Home`, có 2 cách vào màn chi tiết:

- Nhấn card `Top Doctor`
- Nhấn icon `Calendar` ở thanh điều hướng dưới

Tại màn hình chi tiết bạn có thể:

- Xem ảnh và thông tin bác sĩ
- Xem chỉ số kinh nghiệm, rating, review
- Đọc phần `About Me`
- Bấm nút `Voice Call`

### Bước 4. Mở màn gọi điện

Nhấn nút `Voice Call (14.30 - 15.00 PM)` để vào màn cuộc gọi.

Tại đây:

- Bộ đếm thời gian sẽ chạy lùi theo giây
- Nút loa có thể bật/tắt
- Nút microphone có thể bật/tắt
- Nút đỏ dùng để kết thúc cuộc gọi và quay lại màn trước

## 9. Asset và giao diện

Toàn bộ asset chính đã được lưu local trong project:

- Ảnh bác sĩ cho onboarding
- Ảnh avatar và card bác sĩ
- Ảnh nền/ảnh chi tiết
- Icon navigation
- Icon search, notification, star, call, microphone, volume
- SVG cho status bar sáng và tối

Điều này giúp:

- App không phụ thuộc link ảnh tạm thời
- Dễ đóng gói khi build
- Giữ giao diện ổn định hơn so với việc fetch ảnh online

## 10. Kiểm tra chất lượng

Project đã được kiểm tra bằng:

- `flutter analyze`
- `flutter test`

Trạng thái hiện tại:

- Không có lỗi phân tích source
- Smoke test khởi tạo app chạy thành công

## 11. Những phần có thể phát triển thêm

Nếu muốn mở rộng project trong các bước tiếp theo, có thể làm thêm:

- Kết nối dữ liệu động bằng API
- Tạo model và repository cho doctor/appointment
- Bổ sung state management như Provider, Riverpod hoặc Bloc
- Thêm animation chuyển màn hình
- Hoàn thiện bottom navigation thật
- Tạo màn lịch hẹn, chat, profile thật thay vì chỉ điều hướng demo
- Tích hợp audio/video call thật

## 12. Ghi chú

- Project này ưu tiên tái hiện đúng thiết kế hiện có
- Các phần được thêm ngoài Figma chỉ là tương tác tối thiểu để ứng dụng có thể sử dụng và demo luồng cơ bản
- Nếu chỉnh thêm giao diện, nên tiếp tục đối chiếu trực tiếp với file Figma để tránh lệch thiết kế
