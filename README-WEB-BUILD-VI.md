# Demon Skills – build JAR trực tiếp trên web bằng GitHub Actions

Dự án này đã được thiết lập để GitHub tự biên dịch thành mod `.jar`.

## Cách dùng

1. Đăng nhập GitHub và tạo repository mới (nút **New**).
2. Giải nén ZIP này trên máy. Mở thư mục vừa giải nén; bạn sẽ thấy `build.gradle`, `gradlew`, `src/` và `.github/` ngay bên trong.
3. Trên trang repository, chọn **Add file → Upload files**. Tải toàn bộ nội dung bên trong thư mục dự án lên repository, bao gồm cả thư mục ẩn `.github` (trên Windows, bật **View → Show → Hidden items** trong File Explorer để thấy `.github`). Không tải thư mục cha `demonskill-web-build` như một thư mục lồng bên trong repository.
4. Nhấn **Commit changes**. Workflow sẽ tự chạy.
5. Mở tab **Actions**, chọn lần chạy `build`, đợi trạng thái thành công, rồi tải artifact tên **demonskill-jar** ở phần **Artifacts**.
6. Giải nén artifact vừa tải. File `.jar` nằm trong đó.

## Cấu hình build

- Minecraft: 1.20.1
- Loader: Fabric
- Java: 17
- Build: `./gradlew build`

Nếu lần chạy báo lỗi, mở lần chạy trong **Actions**, xem log của job `build` và kiểm tra bước đầu tiên có chữ `failed`.
