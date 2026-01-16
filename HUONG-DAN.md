# Hướng Dẫn Học EmberJS

## Giới thiệu
Chào mừng bạn đến với dự án học EmberJS! EmberJS là một framework JavaScript mạnh mẽ để xây dựng các ứng dụng web hiện đại.

## Cấu trúc dự án

```
ember-learning-project/
├── app/                    # Mã nguồn chính của ứng dụng
│   ├── components/         # Các component
│   ├── controllers/        # Các controller
│   ├── models/            # Các model (dữ liệu)
│   ├── routes/            # Các route (định tuyến)
│   ├── services/          # Các service
│   ├── styles/            # CSS/SCSS
│   ├── templates/         # Các template
│   ├── app.js             # File khởi tạo app
│   └── router.js          # Cấu hình routing
├── config/                # Cấu hình
├── public/                # File tĩnh (images, fonts, etc.)
├── tests/                 # Test cases
└── package.json           # Dependencies
```

## Các lệnh cơ bản

### Khởi động development server
```bash
cd ember-learning-project
npm start
```
Sau đó mở trình duyệt tại: http://localhost:4200

### Tạo component mới
```bash
npx ember generate component ten-component
```

### Tạo route mới
```bash
npx ember generate route ten-route
```

### Tạo model mới
```bash
npx ember generate model ten-model
```

### Chạy tests
```bash
npm test
```

### Build production
```bash
npm run build
```

## Các khái niệm cơ bản

### 1. Routes (Định tuyến)
Routes xác định URL và load dữ liệu cho template.

### 2. Templates
Templates hiển thị giao diện người dùng, sử dụng cú pháp Handlebars.

### 3. Components
Components là các phần tử UI có thể tái sử dụng.

### 4. Models
Models đại diện cho dữ liệu trong ứng dụng.

### 5. Controllers
Controllers xử lý logic và tương tác người dùng.

## Tài nguyên học tập

- [EmberJS Official Guide](https://guides.emberjs.com/)
- [EmberJS API Documentation](https://api.emberjs.com/)
- [Ember CLI Guide](https://cli.emberjs.com/)

## Bắt đầu

1. Chạy `npm start` để khởi động server
2. Mở http://localhost:4200 trong trình duyệt
3. Bắt đầu chỉnh sửa file trong thư mục `app/`
4. Thay đổi sẽ tự động reload trong trình duyệt

Chúc bạn học tốt! 🚀
