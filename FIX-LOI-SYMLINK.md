# Hướng Dẫn Fix Lỗi Symlink trên Windows

## Vấn đề
Lỗi: `EPERM: operation not permitted, symlink`

Đây là lỗi phổ biến khi chạy EmberJS trên Windows vì Windows yêu cầu quyền đặc biệt để tạo symbolic links.

## Giải pháp (Chọn 1 trong 3 cách)

### ✅ Cách 1: Bật Developer Mode (KHUYẾN NGHỊ - Dễ nhất)

**Windows 11:**
1. Nhấn `Windows + I` để mở Settings
2. Vào **Privacy & Security**
3. Chọn **For developers**
4. Bật **Developer Mode**
5. Khởi động lại PowerShell/Terminal
6. Chạy lại `npm start`

**Windows 10:**
1. Nhấn `Windows + I` để mở Settings
2. Vào **Update & Security**
3. Chọn **For developers** ở menu bên trái
4. Bật **Developer Mode**
5. Khởi động lại PowerShell/Terminal
6. Chạy lại `npm start`

### ⚡ Cách 2: Chạy Terminal với quyền Administrator

1. Đóng terminal hiện tại
2. Tìm **PowerShell** hoặc **Command Prompt** trong Start Menu
3. Click chuột phải và chọn **Run as Administrator**
4. Di chuyển đến thư mục dự án:
   ```bash
   cd D:\Downloads\pppppppppp\ember-learning-project
   ```
5. Chạy:
   ```bash
   npm start
   ```

### 🔧 Cách 3: Sử dụng WSL (Windows Subsystem for Linux)

Nếu bạn có WSL đã cài đặt:
1. Mở WSL terminal
2. Di chuyển đến thư mục dự án
3. Chạy `npm start`

## Sau khi fix

Sau khi áp dụng một trong các cách trên, chạy lại:
```bash
cd ember-learning-project
npm start
```

Server sẽ chạy tại: http://localhost:4200

## Lưu ý

- **Cách 1** là tốt nhất vì chỉ cần làm 1 lần và áp dụng cho tất cả các dự án
- **Cách 2** phải làm mỗi lần mở terminal mới
- **Cách 3** yêu cầu cài đặt WSL trước

## Tham khảo thêm

- [EmberJS Windows Guide](https://cli.emberjs.com/release/appendix/windows/)
- [Enable Developer Mode on Windows](https://learn.microsoft.com/en-us/windows/apps/get-started/enable-your-device-for-development)
