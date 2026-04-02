# Bakery Flutter UI

Project Flutter mô phỏng giao diện ứng dụng bakery được dựng từ thiết kế Figma, tập trung vào 3 màn hình mobile:

- Welcome
- Home
- Product detail

Project hiện dùng asset cục bộ trong `assets/images` và có tương tác cơ bản cho luồng xem sản phẩm.

## Tính năng

- Chuyển màn hình giữa `welcome -> home -> detail`
- Chọn sản phẩm từ màn home để mở trang chi tiết
- Tăng giảm số lượng ở trang chi tiết
- Chọn size `S`, `M`, `L`
- Giá tiền thay đổi theo size và quantity
- Toggle favorite ở trang chi tiết
- Mock hành vi `Add to cart` bằng `SnackBar`
- Hỗ trợ build web và preview nhanh từng màn bằng query param:
  - `?screen=welcome`
  - `?screen=home`
  - `?screen=detail`

## Cấu trúc thư mục

```text
week4_1/
|- assets/
|  `- images/
|- lib/
|  |- models/
|  |  `- bakery_product.dart
|  |- screens/
|  |  |- detail_screen.dart
|  |  |- home_screen.dart
|  |  `- welcome_screen.dart
|  |- app.dart
|  `- main.dart
|- web/
|- pubspec.yaml
`- README.md
```

## Yêu cầu môi trường

- Flutter SDK 3.41.x hoặc gần tương đương
- Dart SDK đi kèm theo Flutter
- Thiết bị chạy thử:
  - Chrome cho web
  - hoặc emulator/thiết bị thật cho Android

## Cách chạy project

### 1. Cài dependency

```bash
flutter pub get
```

### 2. Chạy trên Chrome

```bash
flutter run -d chrome
```

### 3. Chạy trên web server

```bash
flutter run -d web-server
```

Sau khi app chạy, có thể dùng query param để mở nhanh từng màn:

- `http://localhost:<port>/?screen=welcome`
- `http://localhost:<port>/?screen=home`
- `http://localhost:<port>/?screen=detail`

### 4. Build web production

```bash
flutter build web
```

File build nằm trong thư mục:

```text
build/web
```

## Asset đang dùng

Các asset chính hiện nằm ở `assets/images/`:

- `welcome_hero.png`
- `home_banner.png`
- `wheat.png`
- `category_slice.png`
- `category_muffin.png`
- `category_cake.png`
- `category_cookies.png`
- `category_donut.png`
- `product_wedding.png`
- `product_birthday.png`
- `detail_cake.png`
- `icon_flame.png`
- `icon_clock.png`
- `icon_weight.png`

## File chính cần chỉnh khi phát triển tiếp

- `lib/app.dart`: điều hướng giữa các màn và state chung
- `lib/screens/home_screen.dart`: giao diện màn home
- `lib/screens/detail_screen.dart`: giao diện màn chi tiết sản phẩm
- `lib/screens/welcome_screen.dart`: giao diện mở đầu
- `lib/models/bakery_product.dart`: model dữ liệu sản phẩm

## Ghi chú

- Giao diện hiện ưu tiên bám sát layout mobile từ Figma.
- Size selector đã có trạng thái highlight rõ khi chọn.
- Project chưa kết nối backend hoặc giỏ hàng thật.
