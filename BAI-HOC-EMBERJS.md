# 📚 Bài Học EmberJS - Todo App

## Tổng quan dự án

Dự án này là một ứng dụng Todo List được xây dựng bằng EmberJS để giúp bạn học các khái niệm cơ bản của framework.

## Cấu trúc code đã tạo

### 1. Components (app/components/)

#### `todo-list.gjs` - Component chính
```javascript
// Các khái niệm quan trọng:
@tracked    // Theo dõi thay đổi dữ liệu
@action     // Định nghĩa hành động
get         // Computed property (tính toán tự động)
```

**Chức năng:**
- Quản lý danh sách todos
- Thêm todo mới
- Đánh dấu hoàn thành
- Xóa todo
- Hiển thị thống kê

#### `nav-bar.gjs` - Navigation
- Component điều hướng đơn giản
- Liên kết giữa các trang

#### `about-page.gjs` - Trang giới thiệu
- Hiển thị thông tin về EmberJS
- Demo về cách tổ chức nội dung

### 2. Templates (app/templates/)

#### `application.gjs` - Template gốc
- Điểm khởi đầu của ứng dụng
- Chứa navigation và outlet cho các route

### 3. Styles (app/styles/)

#### `app.css` - CSS toàn cục
- Styling cho toàn bộ ứng dụng
- Responsive design
- Animations và transitions

## Các khái niệm EmberJS được sử dụng

### 1. Tracked Properties (@tracked)
```javascript
@tracked todos = [];
@tracked newTodoText = '';
```
- Tự động cập nhật UI khi dữ liệu thay đổi
- Không cần setState như React

### 2. Actions (@action)
```javascript
@action
addTodo(event) {
  // Xử lý logic
}
```
- Xử lý sự kiện người dùng
- Có thể truyền tham số

### 3. Computed Properties (get)
```javascript
get completedCount() {
  return this.todos.filter(todo => todo.completed).length;
}
```
- Tự động tính toán lại khi dependencies thay đổi
- Tối ưu performance

### 4. Template Syntax

#### Hiển thị dữ liệu:
```handlebars
{{this.newTodoText}}
<strong>{{this.completedCount}}</strong>
```

#### Lặp qua mảng:
```handlebars
{{#each this.todos as |todo|}}
  <li>{{todo.text}}</li>
{{/each}}
```

#### Điều kiện:
```handlebars
{{#if todo.completed}}
  Hoàn thành
{{/if}}
```

#### Event handling:
```handlebars
{{on 'click' this.addTodo}}
{{on 'input' this.updateNewTodoText}}
```

#### Helper functions:
```handlebars
{{fn this.toggleTodo todo}}
```

### 5. Component Structure (.gjs files)
```javascript
import Component from '@glimmer/component';

export default class MyComponent extends Component {
  // JavaScript logic here
  
  <template>
    <!-- HTML template here -->
  </template>
}
```

## Cách chạy dự án

### Bước 1: Fix lỗi Symlink (Quan trọng!)
Xem file `FIX-LOI-SYMLINK.md` để biết cách fix lỗi symlink trên Windows.

**Khuyến nghị:** Bật Developer Mode trên Windows

### Bước 2: Chạy development server
```bash
cd ember-learning-project
npm start
```

### Bước 3: Mở trình duyệt
Truy cập: http://localhost:4200

## Thử nghiệm và học tập

### Bài tập 1: Thêm tính năng Edit Todo
Thử thêm khả năng chỉnh sửa text của todo

**Gợi ý:**
1. Thêm `@tracked editingId = null`
2. Tạo action `startEdit(todo)` và `saveEdit(todo)`
3. Thêm input field khi đang edit

### Bài tập 2: Lưu vào LocalStorage
Lưu todos vào localStorage để không mất khi refresh

**Gợi ý:**
1. Tạo service để quản lý localStorage
2. Load todos từ localStorage khi khởi tạo
3. Save todos mỗi khi có thay đổi

### Bài tập 3: Thêm Filter
Thêm bộ lọc: All, Active, Completed

**Gợi ý:**
1. Thêm `@tracked filter = 'all'`
2. Tạo computed property `filteredTodos`
3. Thêm buttons để chuyển filter

### Bài tập 4: Tạo Route mới
Tạo route `/about` để hiển thị AboutPage component

**Gợi ý:**
```bash
npx ember generate route about
```

## Tài nguyên học thêm

### Official Documentation
- [EmberJS Guides](https://guides.emberjs.com/)
- [EmberJS API Docs](https://api.emberjs.com/)
- [Ember CLI](https://cli.emberjs.com/)

### Tutorials
- [EmberJS Tutorial](https://guides.emberjs.com/release/tutorial/part-1/)
- [Ember Octane vs Classic](https://guides.emberjs.com/release/upgrading/current-edition/)

### Community
- [EmberJS Discord](https://discord.gg/emberjs)
- [EmberJS Forum](https://discuss.emberjs.com/)

## Các lệnh hữu ích

```bash
# Tạo component mới
npx ember generate component ten-component

# Tạo route mới
npx ember generate route ten-route

# Tạo service mới
npx ember generate service ten-service

# Chạy tests
npm test

# Build production
npm run build

# Lint code
npm run lint
```

## Tips và Best Practices

1. **Sử dụng @tracked cho reactive data**
   - Chỉ track những property cần thiết
   - Tránh track quá nhiều

2. **Actions nên pure khi có thể**
   - Tránh side effects không cần thiết
   - Dễ test hơn

3. **Computed properties cho derived data**
   - Tự động cập nhật
   - Tối ưu performance

4. **Component nhỏ và tập trung**
   - Mỗi component làm một việc
   - Dễ tái sử dụng

5. **CSS modular**
   - Sử dụng class names rõ ràng
   - Tránh global styles conflict

## Kết luận

Dự án này cung cấp nền tảng vững chắc để bạn bắt đầu với EmberJS. Hãy thử nghiệm, phá vỡ code, và học từ những lỗi!

Chúc bạn học tốt! 🚀
