# ember-learning-project

Dự án học EmberJS với ứng dụng Todo List đầy đủ tính năng! 🚀

## 📋 Tổng quan

Đây là một dự án EmberJS hoàn chỉnh được thiết kế để giúp bạn học framework một cách thực tế. Ứng dụng Todo List này bao gồm nhiều tính năng nâng cao và demo các khái niệm quan trọng của EmberJS.

## ✨ Tính năng

### Core Features
- ✅ Thêm, xóa, chỉnh sửa todos
- ✅ Đánh dấu hoàn thành
- ✅ Lưu trữ vào LocalStorage (không mất dữ liệu khi refresh)
- ✅ Filter: All / Active / Completed
- ✅ Priority levels: High / Medium / Low
- ✅ Inline editing (double-click hoặc click edit button)
- ✅ Bulk actions: Clear completed / Clear all
- ✅ Real-time statistics

### UI/UX
- 🎨 Beautiful gradient design
- 🌈 Color-coded priorities
- ⚡ Smooth animations
- 📱 Responsive layout
- 💡 Helpful tips và hints

### Demo Components
- 🔢 Counter component (basic @tracked và @action demo)
- ℹ️ About page với component composition

## 🚀 Bắt đầu

### Yêu cầu
- Node.js v22+ 
- npm 10+

### Cài đặt

Dự án đã được cài đặt sẵn. Nếu cần cài lại:

```bash
npm install
```

### ⚠️ Quan trọng: Fix lỗi Symlink trên Windows

Trước khi chạy, bạn cần fix lỗi symlink. Xem chi tiết trong file `FIX-LOI-SYMLINK.md`

**Cách nhanh nhất:**
1. Mở Settings (Windows + I)
2. Vào **Privacy & Security** → **For developers**
3. Bật **Developer Mode**
4. Khởi động lại terminal

### Chạy Development Server

```bash
npm start
```

Mở trình duyệt tại: http://localhost:4200

### Các lệnh khác

```bash
# Chạy tests
npm test

# Build production
npm run build

# Lint code
npm run lint

# Format code
npm run lint:fix
```

## 📚 Tài liệu

- **[HUONG-DAN.md](./HUONG-DAN.md)** - Hướng dẫn cơ bản về EmberJS
- **[BAI-HOC-EMBERJS.md](./BAI-HOC-EMBERJS.md)** - Giải thích chi tiết về code
- **[TINH-NANG-MOI.md](./TINH-NANG-MOI.md)** - Tính năng nâng cao đã thêm
- **[FIX-LOI-SYMLINK.md](./FIX-LOI-SYMLINK.md)** - Cách fix lỗi Windows

## 🏗️ Cấu trúc dự án

```
ember-learning-project/
├── app/
│   ├── components/          # Các components
│   │   ├── todo-list.gjs   # Component chính
│   │   ├── counter.gjs     # Counter demo
│   │   ├── about-page.gjs  # About page
│   │   └── nav-bar.gjs     # Navigation
│   ├── services/           # Services
│   │   └── todo-storage.js # LocalStorage service
│   ├── styles/             # CSS
│   │   └── app.css         # Main stylesheet
│   ├── templates/          # Templates
│   │   └── application.gjs # Root template
│   ├── app.js              # App initialization
│   └── router.js           # Routing config
├── config/                 # Configuration
├── public/                 # Static files
└── tests/                  # Test files
```

## 🎓 Khái niệm EmberJS được demo

### 1. Components
- Component-based architecture
- .gjs file format (Glimmer components)
- Props và state management

### 2. Tracked Properties
```javascript
@tracked todos = [];
@tracked filter = 'all';
```

### 3. Actions
```javascript
@action
addTodo(event) {
  // Handle user action
}
```

### 4. Services
```javascript
@service todoStorage;
```

### 5. Computed Properties
```javascript
get filteredTodos() {
  return this.todos.filter(...);
}
```

### 6. Template Syntax
```handlebars
{{#each this.todos as |todo|}}
  <li>{{todo.text}}</li>
{{/each}}
```

## 🧪 Bài tập thực hành

1. **Thêm Due Date** - Thêm ngày hết hạn cho todos
2. **Sort Function** - Sắp xếp todos theo priority/date
3. **Categories** - Thêm categories/tags
4. **Search** - Tìm kiếm todos
5. **Dark Mode** - Thêm chế độ dark mode

Chi tiết xem trong `TINH-NANG-MOI.md`

## 📖 Tài nguyên học tập

### Official Docs
- [EmberJS Guides](https://guides.emberjs.com/)
- [EmberJS API](https://api.emberjs.com/)
- [Ember CLI](https://cli.emberjs.com/)

### Tutorials
- [Official Tutorial](https://guides.emberjs.com/release/tutorial/part-1/)
- [Ember Octane Guide](https://guides.emberjs.com/release/upgrading/current-edition/)

### Community
- [Discord](https://discord.gg/emberjs)
- [Forum](https://discuss.emberjs.com/)
- [Stack Overflow](https://stackoverflow.com/questions/tagged/ember.js)

## 🛠️ Công nghệ sử dụng

- **EmberJS 6.9.1** - Framework chính
- **Vite** - Build tool
- **Ember Data** - Data management
- **QUnit** - Testing framework
- **ESLint** - Code linting
- **Prettier** - Code formatting

## 💡 Tips

- Double-click vào todo để edit nhanh
- Dữ liệu tự động lưu vào localStorage
- Sử dụng filter để tổ chức công việc
- Priority colors giúp nhận diện nhanh
- Xem About page để hiểu thêm về EmberJS

## 🤝 Đóng góp

Đây là dự án học tập. Hãy tự do thử nghiệm và mở rộng!

## 📝 License

MIT

## 🎉 Kết luận

Dự án này cung cấp nền tảng vững chắc để bạn bắt đầu với EmberJS. Hãy thử nghiệm, phá vỡ code, và học từ những lỗi!

**Chúc bạn học tốt!** 🚀

---

Made with ❤️ for learning EmberJS
