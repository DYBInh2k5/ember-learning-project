# Đóng góp cho dự án

Cảm ơn bạn quan tâm đến việc đóng góp cho dự án học EmberJS này! 🎉

## Mục đích dự án

Đây là một dự án học tập được thiết kế để giúp người mới bắt đầu học EmberJS thông qua một ứng dụng Todo List thực tế.

## Cách đóng góp

### 1. Báo cáo lỗi (Bug Reports)

Nếu bạn tìm thấy lỗi, hãy tạo issue với thông tin:
- Mô tả lỗi chi tiết
- Các bước để tái hiện lỗi
- Kết quả mong đợi vs kết quả thực tế
- Screenshots (nếu có)
- Môi trường (OS, Node version, Browser)

### 2. Đề xuất tính năng (Feature Requests)

Có ý tưởng tính năng mới? Tuyệt vời!
- Mô tả tính năng và lý do cần thiết
- Giải thích cách tính năng giúp người học
- Đề xuất cách implement (nếu có)

### 3. Pull Requests

#### Quy trình:

1. **Fork repository**
   ```bash
   # Fork trên GitHub, sau đó clone
   git clone https://github.com/your-username/ember-learning-project.git
   cd ember-learning-project
   ```

2. **Tạo branch mới**
   ```bash
   git checkout -b feature/ten-tinh-nang
   # hoặc
   git checkout -b fix/ten-loi
   ```

3. **Cài đặt dependencies**
   ```bash
   npm install
   ```

4. **Thực hiện thay đổi**
   - Viết code rõ ràng, dễ hiểu
   - Thêm comments giải thích (đặc biệt cho người mới)
   - Cập nhật tài liệu nếu cần

5. **Test thay đổi**
   ```bash
   npm start  # Kiểm tra app chạy OK
   npm test   # Chạy tests
   npm run lint  # Kiểm tra code style
   ```

6. **Commit changes**
   ```bash
   git add .
   git commit -m "feat: thêm tính năng XYZ"
   # hoặc
   git commit -m "fix: sửa lỗi ABC"
   ```

7. **Push và tạo PR**
   ```bash
   git push origin feature/ten-tinh-nang
   ```
   Sau đó tạo Pull Request trên GitHub

#### Commit Message Convention:

- `feat:` - Tính năng mới
- `fix:` - Sửa lỗi
- `docs:` - Cập nhật tài liệu
- `style:` - Format code, không thay đổi logic
- `refactor:` - Refactor code
- `test:` - Thêm/sửa tests
- `chore:` - Cập nhật build, dependencies

Ví dụ:
```
feat: thêm chức năng dark mode
fix: sửa lỗi không lưu được todo
docs: cập nhật hướng dẫn cài đặt
```

### 4. Code Style

- Sử dụng ESLint và Prettier (đã config sẵn)
- Chạy `npm run lint:fix` trước khi commit
- Viết code dễ đọc, dễ hiểu
- Thêm comments cho logic phức tạp
- Đặt tên biến/hàm có ý nghĩa

### 5. Tài liệu

Khi thêm tính năng mới:
- Cập nhật README.md
- Thêm vào TINH-NANG-MOI.md
- Giải thích trong BAI-HOC-EMBERJS.md
- Thêm ví dụ code nếu cần

## Ý tưởng đóng góp

### Tính năng có thể thêm:
- [ ] Due dates cho todos
- [ ] Categories/Tags
- [ ] Search function
- [ ] Sort todos
- [ ] Dark mode
- [ ] Export/Import todos
- [ ] Drag & drop reorder
- [ ] Recurring todos
- [ ] Subtasks
- [ ] Notes/Description cho todos

### Cải thiện:
- [ ] Thêm tests
- [ ] Cải thiện UI/UX
- [ ] Accessibility improvements
- [ ] Performance optimization
- [ ] Thêm animations
- [ ] Mobile responsive
- [ ] Internationalization (i18n)

### Tài liệu:
- [ ] Video tutorials
- [ ] Thêm ví dụ code
- [ ] FAQ section
- [ ] Troubleshooting guide
- [ ] Best practices guide

## Câu hỏi?

Nếu có câu hỏi, hãy:
- Tạo issue trên GitHub
- Tham gia [EmberJS Discord](https://discord.gg/emberjs)
- Hỏi trên [EmberJS Forum](https://discuss.emberjs.com/)

## Code of Conduct

- Tôn trọng mọi người
- Giúp đỡ người mới
- Xây dựng cộng đồng tích cực
- Tập trung vào việc học và chia sẻ kiến thức

## Cảm ơn!

Mọi đóng góp đều được đánh giá cao! Dù là sửa typo, cải thiện tài liệu, hay thêm tính năng mới - tất cả đều giúp dự án tốt hơn cho người học EmberJS.

Happy coding! 🚀
